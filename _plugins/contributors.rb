# frozen_string_literal: true

# The contributors of an airport are listed once, for both languages, in
# pages/airports/<icao>/contributors.md, one name per line, with or without a list
# mark in front ("- ANA7875" and "ANA7875" are the same). Empty lines, comments
# and headings are left out.
#
# This adds the "Contributors" section at the end of ja.md and en.md from that
# list, with the names as they are written there: they belong to the team that
# publishes the site, so the Japanese page adds no honorific. A file with no names
# adds nothing.

module Gsjp
  class Contributors < Jekyll::Generator
    safe true
    priority :high

    FILE = "contributors.md"
    MARK = /\A(?:[-*+](?:\s+|\z)|-(?=[^-])|[・•]\s*)/.freeze # a list mark before a name

    def generate(site)
      site.pages.each do |page|
        next unless page.relative_path.match?(%r{\Apages/airports/[^/]+/(ja|en)\.md\z})

        names = names_in(File.join(site.source, File.dirname(page.relative_path), FILE))
        next if names.empty?

        page.content = "#{page.content.rstrip}\n\n## Contributors\n\n#{names.map { |name| "- #{name}\n" }.join}"
      end
    end

    private

    # every line with text is a name; comments are for writers and are left out
    def names_in(path)
      return [] unless File.file?(path)

      text = File.read(path, encoding: "bom|utf-8").gsub(/<!--.*?-->/m, "")
      lines = text.each_line.map(&:strip).reject { |line| line.match?(/\A#+(\s|\z)/) }
      lines.map { |line| line.sub(MARK, "").strip }.reject(&:empty?)
    end
  end
end
