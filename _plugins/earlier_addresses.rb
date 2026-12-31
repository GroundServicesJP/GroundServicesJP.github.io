# frozen_string_literal: true

# Addresses that pages had earlier keep working. For every line of
# _data/earlier_addresses.yml,
#
#     "/an/earlier/address/": /airports/rjcc/
#
# the site gets a small page at the earlier address (layout "redirect"), which
# sends the visitor on to the present page in their language:
# /ja/airports/rjcc/ or /en/airports/rjcc/.
#
# A line that names a page which does not exist is reported and left out.

module Gsjp
  class EarlierAddresses < Jekyll::Generator
    safe true
    priority :low

    def generate(site)
      (site.data["earlier_addresses"] || {}).each do |from, to|
        from = path(from)
        to = path(to)
        next if from == "/"

        unless site.pages.any? { |page| page.url == "/ja#{to}" }
          Jekyll.logger.warn "Earlier addresses:", "#{from} is left out: #{to} is not a page of the site"
          next
        end
        if site.pages.any? { |page| page.url == from }
          Jekyll.logger.warn "Earlier addresses:", "#{from} is left out: a page has this address now"
          next
        end
        page = Jekyll::PageWithoutAFile.new(site, site.source, "", "earlier.html")
        page.content = ""
        page.data.merge!("layout" => "redirect", "permalink" => from, "target" => to, "earlier" => true)
        site.pages << page
      end
    end

    private

    # "/a/b/" whatever slashes were written; "/" for the start page
    def path(text)
      inner = text.to_s.strip.gsub(%r{\A/+|/+\z}, "")
      inner.empty? ? "/" : "/#{inner}/"
    end
  end
end
