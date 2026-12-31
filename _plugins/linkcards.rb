# frozen_string_literal: true

# Link cards that fill themselves in.
#
# A page only names the address:
#
#     {% include linkcard.html url="https://example.com/some/page" %}
#
# The include asks this plugin (Liquid filter "linkcard") for the card's title,
# description and picture.
#
#   * An address on this site ("/ja/airports/rjcc/") takes the title and the
#     cover picture of that page.
#   * For any other address the plugin reads the linked page (its og:title,
#     og:description and og:image, the same data chat apps use for link
#     previews) and saves a small copy of the picture to assets/img/cards/.
#
# The site's own build does this for every card, every time: what was read is
# not kept in the repository (.gitignore lists _data/linkcards.yml and
# assets/img/cards/). On a writer's or maintainer's own machine the results stay
# in those two places between builds, so a card is read only once there; delete
# an entry of _data/linkcards.yml to have that card read again.
#
# Nothing here can stop a build: a page that cannot be read gives a card with
# the address as its title and no picture, and is tried again on the next build.
#
# To set a card's text or picture by hand, write title="...", desc="..." or
# image="/path/to/picture" on the include.
# To build without any network access: LINKCARDS=off, or in _config.yml
#     linkcards:
#       fetch: false

require "cgi"
require "date"
require "digest"
require "net/http"
require "open3"
require "uri"
require "yaml"

module Gsjp
  module LinkCards
    CACHE = "_data/linkcards.yml"
    IMAGE_DIR = "assets/img/cards"
    AGENT = "Mozilla/5.0 (compatible; link-preview)"
    MAX_PAGE = 3_000_000
    MAX_IMAGE = 3_000_000
    WIDTH = 320 # of the saved picture: twice the 160 px a card shows, for sharp screens
    HEADER = <<~TEXT
      # Titles, descriptions and pictures of the link cards ({% include linkcard.html url="..." %}),
      # as _plugins/linkcards.rb read them on this machine. Not kept in the repository: delete
      # an entry to have that card read again. "checked" is the day the linked page was read.
      # Pictures are in assets/img/cards/.
    TEXT

    class << self
      def card(site, url, lang)
        url = url.to_s.strip
        return {} if url.empty?
        return internal(site, url, lang.to_s) if url.start_with?("/")

        cards = (site.data["linkcards"] ||= {})
        entry = cards[url]
        @tried ||= {}
        if (entry.nil? || !entry["checked"]) && fetch?(site) && !@tried[url]
          @tried[url] = true
          found = fetch(site, url)
          # what the entry already says wins over what the page says; a page that
          # cannot be read is asked again next time unless a title is known
          if found || (entry && !entry["title"].to_s.empty?)
            entry = (found || {}).merge(entry || {}) { |_key, fresh, kept| kept.to_s.empty? ? fresh : kept }
            entry["checked"] = Date.today.to_s
            cards[url] = entry
            @dirty = true
          end
        end
        out = (entry || {}).dup
        out.delete("image") unless out["image"] && File.file?(File.join(site.source, out["image"].to_s))
        out
      end

      # Called after the site is written: keep what was learned in this build.
      def save(site)
        return unless @dirty

        @dirty = false
        cards = site.data["linkcards"] || {}
        sorted = cards.keys.sort.each_with_object({}) do |url, memo|
          entry = cards[url]
          memo[url] = %w[title desc image checked].each_with_object({}) do |key, kept|
            kept[key] = entry[key].to_s unless entry[key].to_s.empty?
          end
        end
        path = File.join(site.source, CACHE)
        FileUtils.mkdir_p(File.dirname(path))
        File.write(path, HEADER + sorted.to_yaml(line_width: -1).sub(/\A---\s*\n/, ""), mode: "wb")
        Jekyll.logger.info "Link cards:", "saved #{CACHE} (kept on this machine only)"
      end

      private

      def fetch?(site)
        return false if ENV["LINKCARDS"].to_s.downcase == "off"

        (site.config["linkcards"] || {})["fetch"] != false
      end

      def internal(site, url, lang)
        path = url.sub(/[?#].*\z/m, "")
        page = site.pages.find { |p| p.url == path } || site.pages.find { |p| p.url == "/#{lang}#{path}" }
        return {} unless page

        out = { "title" => page.data["title"].to_s }
        out["image"] = page.data["cover"] if page.data["cover"]
        out
      end

      # {"title", "desc", "image"} read from the page, or nil when it cannot be read.
      def fetch(site, url)
        Jekyll.logger.info "Link cards:", "reading #{url}"
        body, type, final = get(url, MAX_PAGE)
        unless body && type.include?("html")
          Jekyll.logger.warn "Link cards:", "could not read #{url}; the card shows the address only"
          return nil
        end
        html = to_utf8(body, type)
        meta = {}
        html.scan(/<meta\b[^>]*>/im) do |tag|
          attrs = {}
          tag.scan(/([a-zA-Z:_-]+)\s*=\s*(?:"([^"]*)"|'([^']*)')/) { |k, a, b| attrs[k.downcase] = a || b }
          key = (attrs["property"] || attrs["name"]).to_s.downcase
          meta[key] ||= attrs["content"] unless key.empty? || attrs["content"].to_s.strip.empty?
        end
        title = meta["og:title"] || meta["twitter:title"] || html[%r{<title[^>]*>(.*?)</title>}im, 1]
        desc = meta["og:description"] || meta["description"] || meta["twitter:description"]
        out = {}
        out["title"] = clean(title, 200) if title
        out["desc"] = clean(desc, 160) if desc
        image = meta["og:image"] || meta["og:image:secure_url"] || meta["twitter:image"]
        if image
          saved = save_image(site, url, URI.join(final, CGI.unescapeHTML(image.strip)).to_s)
          out["image"] = saved if saved
        end
        out
      rescue StandardError => e
        Jekyll.logger.warn "Link cards:", "#{url}: #{e.class}: #{e.message}"
        nil
      end

      def save_image(site, url, image_url)
        data, = get(image_url, MAX_IMAGE)
        return nil unless data

        data.force_encoding(Encoding::BINARY)
        ext = if data.start_with?("\xFF\xD8\xFF".b) then "jpg"
              elsif data.start_with?("\x89PNG".b) then "png"
              elsif data.start_with?("GIF8".b) then "gif"
              elsif data[0, 4] == "RIFF".b && data[8, 4] == "WEBP".b then "webp"
              end
        return nil unless ext

        name = "#{Digest::SHA1.hexdigest(url)[0, 16]}.#{ext}"
        dir = File.join(site.source, IMAGE_DIR)
        FileUtils.mkdir_p(dir)
        File.binwrite(File.join(dir, name), data)
        name = shrink(dir, name)
        unless site.static_files.any? { |f| f.relative_path == "/#{IMAGE_DIR}/#{name}" }
          site.static_files << Jekyll::StaticFile.new(site, site.source, "/#{IMAGE_DIR}", name)
        end
        "/#{IMAGE_DIR}/#{name}"
      rescue StandardError
        nil
      end

      # A card shows its picture 160 px wide, a preview picture is usually 1200 px:
      # keep a small JPEG (WIDTH px wide) in its place. Uses ImageMagick when it is
      # installed, otherwise what Windows has built in; without either, or when the
      # picture cannot be converted, the picture stays as it was fetched.
      def shrink(dir, name)
        source = File.join(dir, name)
        small = "#{File.basename(name, '.*')}.jpg"
        work = File.join(dir, "#{File.basename(name, '.*')}.tmp.jpg")
        done = shrinkers(source, work).any? do |command|
          File.delete(work) if File.exist?(work)
          _out, status = Open3.capture2e(*command)
          status.success? && File.file?(work) && File.binread(work, 3) == "\xFF\xD8\xFF".b
        rescue StandardError
          false
        end
        unless done
          File.delete(work) if File.exist?(work)
          return name
        end
        File.delete(source)
        File.rename(work, File.join(dir, small))
        small
      rescue StandardError
        name
      end

      def shrinkers(source, target)
        size = "#{WIDTH}x#{WIDTH * 4}>"
        magick = ["#{source}[0]", "-auto-orient", "-background", "white", "-flatten",
                  "-resize", size, "-strip", "-quality", "82", target]
        list = [["magick", *magick]]
        if Gem.win_platform?
          quote = ->(text) { "'#{text.tr('/', '\\').gsub("'", "''")}'" }
          script = <<~PS
            $ErrorActionPreference = 'Stop'
            Add-Type -AssemblyName System.Drawing
            $in = [System.Drawing.Image]::FromFile(#{quote.call(source)})
            $w = [Math]::Min($in.Width, #{WIDTH})
            $h = [Math]::Max(1, [int][Math]::Round($in.Height * $w / $in.Width))
            $out = New-Object System.Drawing.Bitmap $w, $h
            $g = [System.Drawing.Graphics]::FromImage($out)
            $g.Clear([System.Drawing.Color]::White)
            $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
            $g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
            $g.DrawImage($in, 0, 0, $w, $h)
            $codec = [System.Drawing.Imaging.ImageCodecInfo]::GetImageEncoders() | Where-Object { $_.MimeType -eq 'image/jpeg' }
            $p = New-Object System.Drawing.Imaging.EncoderParameters 1
            $p.Param[0] = New-Object System.Drawing.Imaging.EncoderParameter ([System.Drawing.Imaging.Encoder]::Quality), ([long]82)
            $out.Save(#{quote.call(target)}, $codec, $p)
            $g.Dispose(); $out.Dispose(); $in.Dispose()
          PS
          list << ["powershell", "-NoProfile", "-NonInteractive", "-Command", script]
        else
          list << ["convert", *magick] # ImageMagick 6 (on Windows "convert" is another program)
        end
        list
      end

      # [body, content type, final address], or nil. Only http(s); follows up to 5 redirects.
      def get(url, limit, redirects = 5)
        uri = URI.parse(url)
        return nil unless uri.is_a?(URI::HTTP) && uri.host

        Net::HTTP.start(uri.host, uri.port, use_ssl: uri.scheme == "https",
                                            open_timeout: 8, read_timeout: 15) do |http|
          request = Net::HTTP::Get.new(uri)
          request["User-Agent"] = AGENT
          request["Accept"] = "text/html,image/*;q=0.9,*/*;q=0.5"
          request["Accept-Language"] = "en,ja;q=0.8"
          http.request(request) do |response|
            case response
            when Net::HTTPRedirection
              return nil if redirects.zero? || response["location"].to_s.empty?

              return get(URI.join(url, response["location"]).to_s, limit, redirects - 1)
            when Net::HTTPSuccess
              body = +""
              response.read_body do |chunk|
                body << chunk
                return nil if body.bytesize > limit
              end
              return [body, response["content-type"].to_s.downcase, url]
            else
              return nil
            end
          end
        end
        nil
      rescue StandardError
        nil
      end

      def to_utf8(body, type)
        name = type[/charset=([\w-]+)/i, 1] || body.byteslice(0, 4000).to_s.b[/charset=["']?([\w-]+)/i, 1] || "UTF-8"
        encoding = begin
          Encoding.find(name)
        rescue ArgumentError
          Encoding::UTF_8
        end
        body.force_encoding(encoding).encode(Encoding::UTF_8, invalid: :replace, undef: :replace, replace: "")
      end

      # Plain text for a card: no tags, no control or invisible characters, one line.
      def clean(text, max)
        text = CGI.unescapeHTML(text.to_s.gsub(/<[^>]*>/, " "))
        text = text.gsub(/[\p{Cc}\p{Cf}\p{Co}\p{Cn}]/, " ").gsub(/\s+/, " ").strip
        text.length > max ? "#{text[0, max - 1].rstrip}…" : text
      end
    end
  end

  module LinkCardFilter
    # {{ "https://example.com/" | linkcard: page.lang }} -> {"title" => ..., "desc" => ..., "image" => ...}
    def linkcard(url, lang = nil)
      Gsjp::LinkCards.card(@context.registers[:site], url, lang)
    end
  end
end

Liquid::Template.register_filter(Gsjp::LinkCardFilter)

Jekyll::Hooks.register :site, :post_write do |site|
  Gsjp::LinkCards.save(site)
end
