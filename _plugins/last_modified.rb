# Sets `last_modified` on every page from the real history of its files.
#
#   - The date of the last commit that changed the page. For a page kept in a
#     folder (pages/airports/<icao>/ja.md, pages/<name>/en.md) a change to the
#     folder's shared tables, images, GSX profile files or list of contributors
#     counts as well.
#   - A file with changes that are not committed yet (or a copy of the site
#     without git history) uses the file's own time instead.
#
# `date` in the front matter is not touched: it stays the day the page was
# first published. A `last_modified` written in the front matter is ignored.
#
# The build on GitHub must fetch the whole history (fetch-depth: 0 in
# .github/workflows/pages.yml); with a shallow copy every page would get the
# date of the latest commit.
require "open3"
require "time"

module GSJP
  module LastModified
    SHARED = %w[tables img].freeze

    module_function

    def git(source, *args)
      out, status = Open3.capture2("git", "-C", source, "-c", "core.quotepath=off", *args, err: File::NULL)
      status.success? ? out : nil
    rescue SystemCallError
      nil
    end

    # { "pages/airports/rjbd/ja.md" => Time of the newest commit that changed it }
    def committed(source)
      times = {}
      current = nil
      (git(source, "log", "--relative", "--name-only", "--format=%x01%cI", "--", ".") || "").each_line do |line|
        line = line.chomp
        if line.start_with?("\x01")
          current = Time.iso8601(line[1..])
        elsif !line.empty? && current
          times[line] ||= current
        end
      end
      times
    end

    # files that differ from the last commit, or are not in git at all
    def uncommitted(source)
      (git(source, "ls-files", "--modified", "--others", "--exclude-standard") || "").split("\n")
    end

    def files_of(source, path)
      files = [path]
      if %w[ja.md en.md].include?(File.basename(path))
        SHARED.each do |sub|
          folder = File.join(File.dirname(path), sub)
          Dir.glob(File.join(source, folder, "**", "*")).each do |f|
            files << f.delete_prefix(source + "/") if File.file?(f)
          end
        end
        Dir.glob(File.join(source, File.dirname(path), "{gsx-profile*,contributors}.md")).each do |f|
          files << f.delete_prefix(source + "/")
        end
      end
      files
    end

    def apply(site)
      source = site.source.tr("\\", "/")
      times = committed(source)
      dirty = uncommitted(source)
      offset = site.config["time_offset"] || "+09:00"
      site.pages.each do |page|
        next unless File.file?(File.join(source, page.relative_path))
        newest = files_of(source, page.relative_path).map do |f|
          if times.key?(f) && !dirty.include?(f)
            times[f]
          else
            File.mtime(File.join(source, f))
          end
        end.max
        page.data["last_modified"] = newest.getlocal(offset)
      end
    end
  end
end

Jekyll::Hooks.register :site, :post_read do |site|
  GSJP::LastModified.apply(site)
end
