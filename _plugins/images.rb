# Finishes every <img> of the site's own pictures after a page is rendered:
#
#   - width and height are read from the picture file, so the browser keeps the
#     right space free and the text does not jump while pictures arrive;
#   - loading="lazy": a picture is fetched when the reader gets near it. The logo,
#     the icons and a page's cover picture are fetched at once.
#
# Nothing has to be written in the pages for this. A width typed in a page
# (`{: width="240"}`) is kept, and the height is worked out to match.
#
# A short clip is written like a picture, `![](/pages/.../img/clip.mp4)`. It becomes
# a <video> that plays at once, in a loop and without sound, the way an animated
# GIF does, at a small part of a GIF's file size.
module GSJP
  module Images
    module_function

    # [width, height] of a PNG, GIF or JPEG file; nil for anything else.
    def size(path)
      File.open(path, "rb") do |f|
        head = f.read(26).to_s
        return head[16, 8].unpack("NN") if head.start_with?("\x89PNG".b)
        return head[6, 4].unpack("vv") if head.start_with?("GIF8".b)
        return nil unless head.start_with?("\xFF\xD8".b)

        f.seek(2)
        loop do
          marker = f.read(4)
          return nil if marker.nil? || marker.bytesize < 4 || marker.getbyte(0) != 0xFF
          code = marker.getbyte(1)
          length = marker[2, 2].unpack1("n")
          if (0xC0..0xCF).cover?(code) && ![0xC4, 0xC8, 0xCC].include?(code)
            frame = f.read(5)
            return nil if frame.nil? || frame.bytesize < 5
            height, width = frame[1, 4].unpack("nn")
            return [width, height]
          end
          f.seek(length - 2, IO::SEEK_CUR)
        end
      end
    rescue StandardError
      nil
    end

    # [width, height] of an MP4 file, from its first track with a picture; nil otherwise.
    def video_size(path)
      File.open(path, "rb") do |f|
        until f.eof?
          head = f.read(8)
          return nil if head.nil? || head.bytesize < 8
          length, type = head.unpack("Na4")
          body = length - 8
          body = f.read(8).unpack1("Q>") - 16 if length == 1
          body = f.size - f.pos if length.zero?
          return nil if body.negative?
          unless type == "moov"
            f.seek(body, IO::SEEK_CUR)
            next
          end
          moov = f.read(body).to_s
          at = 0
          while (at = moov.index("tkhd", at))
            box = moov[at - 4, 4].unpack1("N")
            width, height = moov[at - 4 + box - 8, 8].unpack("NN").map { |v| v >> 16 }
            return [width, height] if width.positive? && height.positive?
            at += 4
          end
          return nil
        end
      end
      nil
    rescue StandardError
      nil
    end

    VIDEO = /\.mp4\z/i.freeze

    # The <video> that takes the place of a picture tag whose address is a clip.
    def video(tag, src, file)
      kept = tag.scan(/\s(class|id|style|title|width)="([^"]*)"/).map { |name, value| %( #{name}="#{value}") }.join
      dims = (@sizes[file] ||= (File.file?(file) ? video_size(file) : nil) || [])
      if dims.size == 2
        typed = tag[/\swidth="(\d+)"/, 1]
        kept << (typed ? %( height="#{(dims[1] * typed.to_f / dims[0]).round}") : %( width="#{dims[0]}" height="#{dims[1]}"))
      end
      alt = tag[/\salt="([^"]*)"/, 1].to_s
      kept << %( aria-label="#{alt}") unless alt.empty?
      %(<video src="#{src}"#{kept} autoplay loop muted playsinline preload="metadata"></video>)
    end

    def finish(page)
      site = page.site
      base = site.config["baseurl"].to_s
      cover = page.data["cover"].to_s
      @sizes ||= {}
      page.output = page.output.gsub(/<img\b[^>]*>/) do |tag|
        src = tag[/\ssrc="([^"]*)"/, 1].to_s
        path = base.empty? ? src : src.sub(/\A#{Regexp.escape(base)}(?=\/)/, "")
        unless path.start_with?("/") && !path.start_with?("//")
          # a picture kept on another site: its size is unknown, but it can wait as well
          next tag if tag =~ /\sloading="/ || src !~ /\Ahttps?:/
          next tag.sub(/\s*\/?>\z/, %( loading="lazy" decoding="async">))
        end

        path = path.split(/[?#]/).first
        next video(tag, src, File.join(site.source, path)) if path =~ VIDEO

        extra = +""
        unless tag =~ /\sheight="/
          file = File.join(site.source, path)
          dims = (@sizes[file] ||= (File.file?(file) ? size(file) : nil) || [])
          if dims.size == 2 && dims.min.positive?
            typed = tag[/\swidth="(\d+)"/, 1]
            if typed
              extra << %( height="#{(dims[1] * typed.to_f / dims[0]).round}")
            elsif tag !~ /\swidth="/
              extra << %( width="#{dims[0]}" height="#{dims[1]}")
            end
          end
        end
        eager = path.start_with?("/assets/img/site/") || (!cover.empty? && path == cover)
        extra << %( loading="lazy" decoding="async") unless eager || tag =~ /\sloading="/
        extra.empty? ? tag : tag.sub(/\s*\/?>\z/, "#{extra}>")
      end
    end
  end
end

Jekyll::Hooks.register :pages, :post_render do |page|
  GSJP::Images.finish(page) if page.output_ext == ".html" && page.output
end
