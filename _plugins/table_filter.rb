# frozen_string_literal: true

# The operator and spot tables get a field above them that filters their rows
# (assets/js/site.js). The field is for these tables only, not for every table of
# a page, so this marks them: each line of ja.md / en.md that includes a shared
# table,
#
#   {% include_relative tables/operators.md %}
#   {% include_relative tables/spots-domestic-passenger.md %}
#
# is put in a box with the class "filter-rows". The tables that {% operators %}
# prints (_plugins/operators.rb) carry the class "operators" and need no box.

module Gsjp
  class TableFilter < Jekyll::Generator
    safe true

    INCLUDE = /^[ \t]*\{%-?\s*include_relative\s+tables\/(?:operators|spots)[^\s%]*\s*-?%\}[ \t]*$/.freeze

    def generate(site)
      site.pages.each do |page|
        next unless page.relative_path.match?(%r{\Apages/.+/(ja|en)\.md\z})

        page.content = page.content.gsub(INCLUDE) do |line|
          "<div class=\"filter-rows\" markdown=\"1\">\n\n#{line.strip}\n\n</div>"
        end
      end
    end
  end
end
