# frozen_string_literal: true

# An airport page takes its address from its folder and its title from its
# name and ICAO code, so its front matter needs no "permalink" and no "title":
#
#   pages/airports/rjcc/ja.md -> /ja/airports/rjcc/
#   pages/airports/rjcc/en.md -> /en/airports/rjcc/
#   name: "Saga Airport" + icao: RJFS -> title "Saga Airport (RJFS)"
#
# (The other pages, pages/<name>/ja.md and en.md, state both themselves.)

Jekyll::Hooks.register :pages, :post_init do |page|
  match = page.relative_path.match(%r{\Apages/airports/([^/]+)/(ja|en)\.md\z})
  next unless match

  page.data["permalink"] ||= "/#{match[2]}/airports/#{match[1]}/"
  name = page.data["name"].to_s.strip
  icao = page.data["icao"].to_s.strip
  page.data["title"] ||= icao.empty? ? name : "#{name} (#{icao})" unless name.empty?
end
