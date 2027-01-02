# frozen_string_literal: true

# Prints an airport's operator tables (ground handling, catering, refueling) from the
# airline-operator file of the JSON Service repository, with the tag
#
#   {% operators %}
#
# in ja.md and en.md of an airport. The airport is the page's `icao`.
#
# A remark for under the heading of one block is written in the page, before the tag:
#
#   {% operators_note domestic_cargo %}
#   SJO is Yamato Transport.
#   {% endoperators_note %}
#
# The files are not part of this repository. A build reads them from the folder
# _json_service/ (a copy of GroundServicesJP_JSONService; the workflows fetch it), or
# from the folder named in the environment variable GSJP_JSON_SERVICE:
#
#   airline_operator_corr_dicts/<airport>-operator-corr-dict.json   the airport's airlines (format 2)
#   reference/gsx_operator_code_names.json                          operator code -> name on the logo
#   reference/airline_domestic_names.json                           airline ICAO code -> name used in Japan
#   reference/airline_iata_codes.json                               airline ICAO code -> IATA code
#
# What a table shows:
#   - one table per block of the file (domestic / international x passenger / cargo),
#     with a heading above each when the airport has more than one;
#   - one airline per row; airlines marked "on_page": false are left out;
#   - in an international block an airline is written ICAO/IATA ("EOK/RF"), in a
#     domestic block by its name in Japan;
#   - in an operator cell the name of the logo as the name file writes it, and under
#     it in small grey print the company that really does the work for that airline,
#     when its entry names one (irl_ground_handling, irl_catering, irl_refueling);
#   - when more than one logo serves an airline, so that one has to be chosen, the
#     field is a list of options ({ "code", "text", "irl" }, the main one first) and
#     the cell has one line for each: the logo's name, the option's own text as the
#     file writes it ("text", e.g. what that operator does there) and the company that
#     does the work ("irl");
#   - an empty cell for an operator that is not known (null);
#   - in the last column whether the airline flies here: "operation" is regular (also
#     when it is left out; the cell stays empty), seasonal, temporary, charter or
#     suspended;
#   - no catering column for cargo, nor when no listed airline has a "catering" field
#     (an airport without catering); no refueling column when no listed airline has a
#     "refueling" field (an airport without refueling);
#   - headings and fixed words in the language of the page;
#   - in red, everything that changed since the file's first version in this format
#     (a change of the company under a logo alone, the irl text, is not marked);
#   - above the tables, the day the airport's file was last changed.
#
# A page that uses the tag also takes the file's last change for its "updated" date.
# The build stops when the folder, the airport's file or one of its values is wrong.
require "cgi"
require "json"
require "open3"
require "time"

module Gsjp
  module Operators
    FOLDER = "_json_service"
    SOURCE = "https://github.com/GroundServicesJP/GroundServicesJP_JSONService"
    AIRPORT_FILES = "airline_operator_corr_dicts/*.json"
    OPERATOR_NAMES = "reference/gsx_operator_code_names.json"
    AIRLINE_NAMES = "reference/airline_domestic_names.json"
    IATA_CODES = "reference/airline_iata_codes.json"
    TAG = /\{%-?\s*operators\s*-?%\}/.freeze

    BLOCKS = {
      "domestic_passenger" => { "ja" => "国内旅客線", "en" => "Domestic Passenger" },
      "international_passenger" => { "ja" => "国際旅客線", "en" => "International Passenger" },
      "domestic_cargo" => { "ja" => "国内貨物便", "en" => "Domestic Cargo" },
      "international_cargo" => { "ja" => "国際貨物便", "en" => "International Cargo" }
    }.freeze
    KINDS = %w[ground_handling catering refueling].freeze
    OPERATION = %w[regular seasonal temporary charter suspended].freeze # the first one is meant when the field is left out
    WORDS = {
      "ja" => {
        "airline" => "航空会社", "ground_handling" => "グラハン", "catering" => "機内食", "refueling" => "給油",
        "operation" => "運航状況", "updated" => "更新日",
        "regular" => "", "seasonal" => "季節運航", "temporary" => "臨時便", "charter" => "チャーター", "suspended" => "運航休止"
      },
      "en" => {
        "airline" => "Airline", "ground_handling" => "Ground Handling", "catering" => "Catering", "refueling" => "Refueling",
        "operation" => "Status", "updated" => "Updated",
        "regular" => "", "seasonal" => "Seasonal", "temporary" => "Temporary Flight", "charter" => "Charter", "suspended" => "Suspended"
      }
    }.freeze

    class Error < StandardError; end

    class << self
      attr_reader :state
    end

    module_function

    def folder(site)
      File.expand_path(ENV["GSJP_JSON_SERVICE"].to_s.empty? ? FOLDER : ENV["GSJP_JSON_SERVICE"], site.source)
    end

    def read_json(path)
      JSON.parse(File.read(path, encoding: "bom|utf-8"))
    rescue JSON::ParserError => e
      raise Error, "#{path} is not valid JSON: #{e.message}"
    end

    def git(dir, *args)
      out, status = Open3.capture2("git", "-C", dir, "-c", "core.quotepath=off", *args, err: File::NULL)
      status.success? ? out.force_encoding("UTF-8") : nil
    rescue SystemCallError
      nil
    end

    # The file as it was when it first had this format: what red text is compared with.
    # The first files of format 2 named the companies in one block of the file, not on
    # each airline; those versions are passed over, or every company would be red.
    def first_version(dir, file)
      (git(dir, "log", "--reverse", "--format=%H", "--", file) || "").split("\n").each do |commit|
        text = git(dir, "show", "#{commit}:#{file}") or next
        data = begin
          JSON.parse(text.sub(/\A\uFEFF/, ""))
        rescue JSON::ParserError
          next
        end
        return data if data.is_a?(Hash) && data["format"] == 2 && !data.key?("irl_companies")
      end
      nil
    end

    # The time of the file's last change: its last commit, or the file's own time
    # when it has changes that are not committed (or the folder has no history).
    def changed_at(dir, file)
      clean = git(dir, "status", "--porcelain", "--", file)
      stamp = clean && clean.strip.empty? ? git(dir, "log", "-1", "--format=%cI", "--", file).to_s.strip : ""
      stamp.empty? ? File.mtime(File.join(dir, file)) : Time.iso8601(stamp)
    end

    def load(site)
      dir = folder(site)
      @state = { dir: dir, airports: {}, offset: site.config["time_offset"] || "+09:00" }
      return unless File.directory?(dir)

      @state[:operator_names] = read_json(File.join(dir, OPERATOR_NAMES))
      @state[:airline_names] = read_json(File.join(dir, AIRLINE_NAMES)).fetch("airlines", {})
      @state[:iata] = read_json(File.join(dir, IATA_CODES)).fetch("airlines", {})
      Dir.glob(File.join(dir, AIRPORT_FILES)).sort.each do |path|
        data = read_json(path)
        next unless data.is_a?(Hash) && data["format"] == 2 # files in the earlier format have no tables

        file = path.delete_prefix("#{dir}/")
        icao = data["airport"].to_s.upcase
        raise Error, "#{file}: \"airport\" is missing" if icao.empty?
        raise Error, "#{file}: #{icao} already has the file #{@state[:airports][icao][:file]}" if @state[:airports].key?(icao)

        @state[:airports][icao] = { file: file, data: data, first: first_version(dir, file), changed: changed_at(dir, file) }
      end
    end

    # the "updated" date of the pages that print the tables
    def date_pages(site)
      site.pages.each do |page|
        airport = @state[:airports][page.data["icao"].to_s.upcase]
        next unless airport && page.content.to_s.match?(TAG)

        changed = airport[:changed].getlocal(@state[:offset])
        page.data["last_modified"] = [page.data["last_modified"], changed].compact.max
      end
    end

    def html(icao, lang, notes = {})
      dir = @state[:dir]
      unless File.directory?(dir)
        raise Error, "The airline-operator files are missing. Get them once with: git clone #{SOURCE} #{FOLDER}"
      end
      airport = @state[:airports][icao] or
        raise Error, "No airline-operator file in format 2 says \"airport\": \"#{icao}\" (#{AIRPORT_FILES})"

      data = airport[:data]
      unknown = data.keys.select { |key| key.end_with?("_passenger", "_cargo") } - BLOCKS.keys
      raise Error, "#{airport[:file]}: unknown block #{unknown.join(', ')}" unless unknown.empty?

      blocks = BLOCKS.keys.select { |block| data[block].is_a?(Hash) }
      raise Error, "#{airport[:file]}: no block of airlines" if blocks.empty?

      stray = notes.keys - blocks
      raise Error, "{% operators_note %}: #{icao} has no block #{stray.join(', ')}" unless stray.empty?

      words = WORDS[lang] || WORDS["en"]
      day = airport[:changed].getlocal(@state[:offset])
      updated = "<p class=\"table-updated\">#{h(words['updated'])} : " \
                "<time datetime=\"#{day.strftime('%Y-%m-%d')}\">#{day.strftime('%Y.%m.%d')}</time></p>"
      tables = blocks.map do |block|
        heading = blocks.size > 1 ? "### #{BLOCKS[block][lang] || BLOCKS[block]['en']}\n\n" : ""
        note = notes[block].to_s.empty? ? "" : "#{notes[block]}\n{: .info}\n\n"
        heading + note + table(airport, block, words)
      end
      ([updated] + tables).join("\n\n")
    end

    def table(airport, block, words)
      data = airport[:data]
      first = airport[:first]
      listed = data[block].values.select { |entry| entry.is_a?(Hash) && entry["on_page"] != false }
      kinds = KINDS.select { |kind| kind == "ground_handling" || listed.any? { |entry| entry.key?(kind) } }
      kinds -= ["catering"] if block.end_with?("_cargo")
      rows = data[block].map do |airline, entry|
        raise Error, "#{airport[:file]}: #{block} #{airline} is not an object" unless entry.is_a?(Hash)
        next if entry["on_page"] == false

        before = first && first.dig(block, airline)
        # an airline that was not in the table at first: the whole row is red
        fresh = first && (!before.is_a?(Hash) || before["on_page"] == false)
        cells = [mark(h(airline_name(block, airline)), fresh)]
        kinds.each do |kind|
          now = options(entry, kind, "#{airport[:file]}: #{block} #{airline} #{kind}")
          was = before.is_a?(Hash) ? earlier(before, kind) : nil
          # red for a new or changed logo or option text; the company under it (irl) is not compared
          lines = now.map { |option| mark(operator(kind, option), fresh || (was && was.none? { |old| same_logo?(old, option) })) }
          cells << (lines.size > 1 ? lines.map { |line| "<span class=\"option\">#{line}</span>" }.join : lines.join)
        end
        flies = entry["operation"] || OPERATION.first
        unless OPERATION.include?(flies)
          raise Error, "#{airport[:file]}: #{block} #{airline} operation must be one of #{OPERATION.join(', ')}"
        end
        cells << mark(h(words[flies]), fresh || (before.is_a?(Hash) && flies != (before["operation"] || OPERATION.first)))
        "<tr>#{cells.map { |cell| "<td>#{cell}</td>" }.join}</tr>"
      end.compact
      head = (["airline"] + kinds + ["operation"]).map { |word| "<th>#{h(words[word])}</th>" }.join
      "<table class=\"operators\">\n<thead>\n<tr>#{head}</tr>\n</thead>\n<tbody>\n#{rows.join("\n")}\n</tbody>\n</table>"
    end

    def h(text)
      CGI.escapeHTML(text.to_s)
    end

    def same_logo?(one, other)
      one["code"] == other["code"] && one["text"] == other["text"]
    end

    def mark(html, red)
      red ? "<span class=\"red\">#{html}</span>" : html
    end

    def airline_name(block, icao)
      if block.start_with?("international_")
        iata = @state[:iata].dig(icao.upcase, "iata").to_s
        raise Error, "#{IATA_CODES} has no IATA code for #{icao}" if iata.empty?

        return "#{icao}/#{iata}"
      end

      name = @state[:airline_names].dig(icao.upcase, "name").to_s
      name.empty? ? icao : name
    end

    # the company that really does the work for this airline: "irl_<kind>" in its entry
    def irl(entry, kind)
      own = entry["irl_#{kind}"]
      own.is_a?(String) && !own.empty? ? own : nil
    end

    # What an entry says about one kind of operator, as a list of options: none when the
    # operator is not known (null), one for a code, and one for each member when the
    # field is a list (more than one logo serves the airline; the main one comes first).
    def options(entry, kind, where)
      value = entry[kind]
      case value
      when nil then []
      when String then [{ "code" => value, "text" => nil, "irl" => irl(entry, kind) }]
      when Array
        raise Error, "#{where} is an empty list" if value.empty?
        if entry.key?("irl_#{kind}")
          raise Error, "#{where} is a list: name the company in each option as \"irl\", not in irl_#{kind}"
        end
        value.map do |option|
          unless option.is_a?(Hash) && option["code"].is_a?(String) && !option["code"].empty?
            raise Error, "#{where}: every option needs a \"code\""
          end
          text, company = option["text"], option["irl"]
          raise Error, "#{where}: an option's \"text\" must be text" unless text.nil? || text.is_a?(String)
          { "code" => option["code"], "text" => text.to_s.empty? ? nil : text,
            "irl" => company.is_a?(String) && !company.empty? ? company : nil }
        end
      else
        raise Error, "#{where} must be a code, null or a list of options"
      end
    end

    # the same for the file's first version, which is only compared with
    def earlier(entry, kind)
      options(entry, kind, "")
    rescue Error
      []
    end

    # the logo's name as the name file writes it ("AAS (Asahi Airport Service)"), or the
    # code when the file has no name for it; after it the option's own text, when it
    # has one; under it the company that does the work
    def operator(kind, option)
      names = @state[:operator_names][kind]
      name = (names.is_a?(Hash) ? names.dig(option["code"].upcase, "name") : nil).to_s
      name = option["code"] if name.empty?
      text = option["text"] ? "#{h(name)}: #{h(option['text'])}" : h(name)
      option["irl"].to_s.empty? ? text : "#{text}<span class=\"irl\">#{h(option['irl'])}</span>"
    end

    class Tag < Liquid::Tag
      def render(context)
        page = context.registers[:page]
        icao = page["icao"].to_s.upcase
        raise Error, "#{page['path']}: {% operators %} needs the page's \"icao\"" if icao.empty?

        notes = (context.registers[:operator_notes] || {})[page["path"]] || {}
        Operators.html(icao, page["lang"].to_s, notes)
      rescue Error => e
        raise Jekyll::Errors::FatalException, "Operator tables: #{e.message}"
      end
    end

    # keeps a remark for the tag that follows it in the same page; prints nothing itself
    class Note < Liquid::Block
      def initialize(tag_name, markup, tokens)
        super
        @block = markup.strip
      end

      def render(context)
        unless BLOCKS.key?(@block)
          raise Jekyll::Errors::FatalException,
                "Operator tables: {% operators_note %} needs one of #{BLOCKS.keys.join(', ')}"
        end
        page = context.registers[:page]
        ((context.registers[:operator_notes] ||= {})[page["path"]] ||= {})[@block] = super.to_s.strip
        ""
      end
    end
  end
end

Liquid::Template.register_tag("operators", Gsjp::Operators::Tag)
Liquid::Template.register_tag("operators_note", Gsjp::Operators::Note)

# after _plugins/last_modified.rb, which sets the date this one may move forward
Jekyll::Hooks.register :site, :post_read, priority: :low do |site|
  begin
    Gsjp::Operators.load(site)
  rescue Gsjp::Operators::Error => e
    raise Jekyll::Errors::FatalException, "Operator tables: #{e.message}"
  end
  Gsjp::Operators.date_pages(site)
end
