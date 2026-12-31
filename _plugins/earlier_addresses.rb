# frozen_string_literal: true

# Addresses that pages and pictures had earlier keep working. For every line of
# _data/earlier_addresses.yml:
#
#     "/an/earlier/address/": /airports/rjcc/
#
#   a present page (it ends with "/"). The site gets a small page at the earlier
#   address (layout "redirect"), which sends the visitor on to the present page in
#   their language, /ja/airports/rjcc/ or /en/airports/rjcc/. For link previews in
#   chat apps and on social media it carries the present page's title, description
#   and cover picture, in both languages.
#
#     "/an/earlier/picture.jpg": /pages/airports/rjcc/img/cover.jpg
#
#   a present file. The built site gets a copy of it at the earlier address, so
#   that link previews made earlier show their picture again. Previews of pull
#   requests and of forks are built without these copies, to keep them small.
#
# A line that names a page or a file which does not exist is reported and left out.

module Gsjp
  class EarlierAddresses < Jekyll::Generator
    safe true
    priority :low

    class << self
      # [[earlier address, present file], ...] of the build that is running
      attr_accessor :copies

      def write_copies(site)
        (copies || []).each do |address, file|
          target = site.in_dest_dir(address)
          FileUtils.mkdir_p(File.dirname(target))
          FileUtils.cp(file, target)
        end
      end
    end

    def generate(site)
      self.class.copies = []
      (site.data["earlier_addresses"] || {}).each do |from, to|
        if to.to_s.strip.end_with?("/")
          forward(site, path(from), path(to))
        else
          copy(site, from.to_s.strip, to.to_s.strip)
        end
      end
    end

    private

    def forward(site, from, to)
      return if from == "/"

      ja = site.pages.find { |page| page.url == "/ja#{to}" }
      en = site.pages.find { |page| page.url == "/en#{to}" }
      unless ja
        Jekyll.logger.warn "Earlier addresses:", "#{from} is left out: #{to} is not a page of the site"
        return
      end
      if site.pages.any? { |page| page.url == from }
        Jekyll.logger.warn "Earlier addresses:", "#{from} is left out: a page has this address now"
        return
      end
      page = Jekyll::PageWithoutAFile.new(site, site.source, "", "earlier.html")
      page.content = ""
      page.data.merge!("layout" => "redirect", "permalink" => from, "target" => to, "earlier" => true,
                       "card" => card(site, ja, en))
      site.pages << page
    end

    # What a link preview of the earlier address shows: the present page's title and
    # description in both languages, and its cover picture.
    def card(site, ja, en)
      pages = [["ja", ja], ["en", en]].select { |_lang, page| page }
      titles = pages.map { |_lang, page| page.data["title"].to_s.strip }.reject(&:empty?).uniq
      texts = pages.map { |lang, page| describe(site, lang, page) }.reject(&:empty?).uniq
      cover = pages.map { |_lang, page| page.data["cover"].to_s.strip }.reject(&:empty?).first
      { "title" => titles.join(" / "), "description" => texts.join(" "), "image" => cover.to_s }
    end

    # The page's own description, or the fixed sentence of an airport page or of
    # a list of airports (_layouts/default.html does the same for the page itself).
    def describe(site, lang, page)
      own = page.data["description"].to_s.strip
      return own unless own.empty?
      return "" unless %w[airport list].include?(page.data["layout"])

      sentence = ((site.data["ui"] || {})[lang] || {})["#{page.data['layout']}_description"].to_s
      sentence.sub("%TITLE%") { page.data["title"].to_s }
    end

    def copy(site, from, to)
      return if site.config["preview"]

      file = site.in_source_dir(to)
      if from.start_with?("/") && !from.end_with?("/") && File.file?(file)
        self.class.copies << [from, file]
      else
        Jekyll.logger.warn "Earlier addresses:", "#{from} is left out: #{to} is not a file of the site"
      end
    end

    # "/a/b/" whatever slashes were written; "/" for the start page
    def path(text)
      inner = text.to_s.strip.gsub(%r{\A/+|/+\z}, "")
      inner.empty? ? "/" : "/#{inner}/"
    end
  end
end

Jekyll::Hooks.register :site, :post_write do |site|
  Gsjp::EarlierAddresses.write_copies(site)
end
