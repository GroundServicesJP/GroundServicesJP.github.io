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
# The other websites are asked rarely. What a build has read is published with
# the site, as assets/linkcards.json beside the pictures, and every later build -
# on GitHub, in a fork, on a writer's machine - takes its cards from the
# published site (_config.yml, "linkcards: published:"). A card is read from its
# own website again after REFRESH days and a few more, a different number for
# every card, so that one website is not asked for all its pages at once.
#
# Nothing of this is kept in the repository (.gitignore lists
# _data/linkcards.yml and assets/img/cards/). On a writer's or maintainer's own
# machine the cards stay in those two places between builds; delete an entry of
# _data/linkcards.yml to have that card taken again.
#
# A website that protects itself against many requests answers with a waiting
# page ("One moment, please...") in place of the real one. Such an answer is
# never taken for a card. The plugin waits between two requests to the same
# website; when a website refuses, it tries once more and then leaves that
# website alone for the rest of the build.
#
# Nothing here can stop a build: a card that cannot be read keeps what the
# published site shows for it. If that is nothing, the card has the address as
# its title and no picture, and is tried again on the next build.
#
# To set a card's text or picture by hand, write title="...", desc="..." or
# image="/path/to/picture" on the include.
# To build without any network access: LINKCARDS=off, or in _config.yml
#     linkcards:
#       fetch: false

require "cgi"
require "date"
require "digest"
require "json"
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
    LIST = "assets/linkcards.json" # the cards of a built site, for the builds after it
    REFRESH = 14 # days before a card is read from its own website again (up to twice that)
    PAUSE = 1.5 # seconds between two requests to the same website
    RETRY_AFTER = 6 # seconds before the second try at a website that refused
    # how the waiting pages for automatic visitors are titled
    WAITING = /\A\W*(?:one moment|just a moment|please wait|attention required|access denied|checking your browser|verifying you are human|are you a robot|security check|too many requests|403 forbidden|429 too many|503 service)/i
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
        (@used ||= {})[url] = true
        @tried ||= {}
        if (entry.nil? || !entry["checked"]) && fetch?(site) && !@tried[url]
          @tried[url] = true
          # the published site's card while it is recent; else the page itself, and
          # the published card again if the page cannot be read
          known = published(site, url)
          found = known && recent?(url, known) ? known : (fetch(site, url) || known)
          # what the entry already says wins over what was found; a page that
          # cannot be read is asked again next time unless a title is known
          if found || (entry && !entry["title"].to_s.empty?)
            entry = (found || {}).merge(entry || {}) { |_key, fresh, kept| kept.to_s.empty? ? fresh : kept }
            # a card taken from the published site keeps the day it was read
            entry["checked"] = (found && found["checked"]) || Date.today.to_s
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
        publish_list(site)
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

      # The cards of the published site, {address => {"title", "desc", "image", "checked"}}.
      def published_list(site)
        return @list if @list

        @list = {}
        @base = (site.config["linkcards"] || {})["published"].to_s.sub(%r{/+\z}, "")
        return @list if @base.empty?

        @own = URI.parse(@base).host
        body, = get("#{@base}/#{LIST}", MAX_PAGE)
        data = body && JSON.parse(body.force_encoding(Encoding::UTF_8))
        @list = data if data.is_a?(Hash)
        Jekyll.logger.info "Link cards:", "#{@base} has #{@list.size} cards to take"
        @list
      rescue StandardError
        @list = {}
      end

      # What the published site shows for this address, its picture copied from
      # there; nil when it shows nothing that can be used.
      def published(site, url)
        entry = published_list(site)[url]
        return nil unless entry.is_a?(Hash)

        title = clean(entry["title"], 200)
        return nil if title.empty? || title =~ WAITING

        out = { "title" => title, "checked" => Date.iso8601(entry["checked"].to_s).to_s }
        out["desc"] = clean(entry["desc"], 160) unless entry["desc"].to_s.strip.empty?
        image = entry["image"].to_s
        unless image.empty?
          name = File.basename(image)
          return nil unless image == "/#{IMAGE_DIR}/#{name}" &&
                            name =~ /\A#{Digest::SHA1.hexdigest(url)[0, 16]}\.(jpg|png|gif|webp)\z/

          file = File.join(site.source, IMAGE_DIR, name)
          unless File.file?(file)
            data, = get("#{@base}#{image}", MAX_IMAGE)
            return nil unless data && kind(data)

            FileUtils.mkdir_p(File.dirname(file))
            File.binwrite(file, data)
          end
          publish_image(site, name)
          out["image"] = image
        end
        out
      rescue StandardError
        nil
      end

      def recent?(url, entry)
        age = (Date.today - Date.iso8601(entry["checked"])).to_i
        age >= 0 && age < REFRESH + Digest::SHA1.hexdigest(url)[0, 4].to_i(16) % REFRESH
      end

      # Written into the built site: the cards this build shows, for the builds after it.
      def publish_list(site)
        cards = site.data["linkcards"] || {}
        list = (@used || {}).keys.sort.each_with_object({}) do |url, memo|
          entry = cards[url]
          next unless entry && !entry["checked"].to_s.empty? && !entry["title"].to_s.empty?

          memo[url] = %w[title desc image checked].each_with_object({}) do |key, kept|
            kept[key] = entry[key].to_s unless entry[key].to_s.empty?
          end
          image = memo[url]["image"]
          memo[url].delete("image") unless image && File.file?(File.join(site.source, image))
        end
        return if list.empty?

        path = File.join(site.dest, LIST)
        FileUtils.mkdir_p(File.dirname(path))
        File.write(path, JSON.pretty_generate(list), mode: "wb")
      rescue StandardError => e
        Jekyll.logger.warn "Link cards:", "#{LIST} not written: #{e.class}: #{e.message}"
      end

      # {"title", "desc", "image"} read from the page, or nil when it cannot be read.
      # A website that refuses is asked once more, then not again in this build.
      def fetch(site, url)
        host = begin
          URI.parse(url).host.to_s
        rescue URI::InvalidURIError
          ""
        end
        @resting ||= {}
        if @resting[host]
          Jekyll.logger.warn "Link cards:", "not asked, #{host} refused before: #{url}"
          return nil
        end
        Jekyll.logger.info "Link cards:", "reading #{url}"
        @refused = false
        out = read(site, url)
        if out.nil? && @refused
          sleep RETRY_AFTER
          @refused = false
          out = read(site, url)
          @resting[host] = true if out.nil? && @refused
        end
        Jekyll.logger.warn "Link cards:", "could not read #{url}#{' (the website refused)' if @refused}" if out.nil?
        out
      end

      def read(site, url)
        body, type, final = get(url, MAX_PAGE)
        return nil unless body && type.include?("html")

        html = to_utf8(body, type)
        meta = {}
        html.scan(/<meta\b[^>]*>/im) do |tag|
          attrs = {}
          tag.scan(/([a-zA-Z:_-]+)\s*=\s*(?:"([^"]*)"|'([^']*)')/) { |k, a, b| attrs[k.downcase] = a || b }
          key = (attrs["property"] || attrs["name"]).to_s.downcase
          meta[key] ||= attrs["content"] unless key.empty? || attrs["content"].to_s.strip.empty?
        end
        title = meta["og:title"] || meta["twitter:title"] || html[%r{<title[^>]*>(.*?)</title>}im, 1]
        if clean(title, 200) =~ WAITING # a waiting page for automatic visitors, not the page itself
          @refused = true
          return nil
        end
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

        ext = kind(data)
        return nil unless ext

        name = "#{Digest::SHA1.hexdigest(url)[0, 16]}.#{ext}"
        dir = File.join(site.source, IMAGE_DIR)
        FileUtils.mkdir_p(dir)
        File.binwrite(File.join(dir, name), data)
        name = shrink(dir, name)
        publish_image(site, name)
        "/#{IMAGE_DIR}/#{name}"
      rescue StandardError
        nil
      end

      # "jpg", "png", "gif" or "webp" by the first bytes; nil for anything else.
      def kind(data)
        data.force_encoding(Encoding::BINARY)
        if data.start_with?("\xFF\xD8\xFF".b) then "jpg"
        elsif data.start_with?("\x89PNG".b) then "png"
        elsif data.start_with?("GIF8".b) then "gif"
        elsif data[0, 4] == "RIFF".b && data[8, 4] == "WEBP".b then "webp"
        end
      end

      # A picture saved during the build is not in Jekyll's list of files yet.
      def publish_image(site, name)
        return if site.static_files.any? { |f| f.relative_path == "/#{IMAGE_DIR}/#{name}" }

        site.static_files << Jekyll::StaticFile.new(site, site.source, "/#{IMAGE_DIR}", name)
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

        pause(uri.host)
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
              @refused = true if %w[403 429 503].include?(response.code)
              return nil
            end
          end
        end
        nil
      rescue StandardError
        nil
      end

      # Not more than one request in PAUSE seconds to a website (the published site
      # itself is not made to wait).
      def pause(host)
        @asked ||= {}
        wait = @asked[host] && host != @own ? PAUSE - (Time.now - @asked[host]) : 0
        sleep(wait) if wait.positive?
        @asked[host] = Time.now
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
