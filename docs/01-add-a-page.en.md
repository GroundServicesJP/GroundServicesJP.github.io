# Add a page

After this file you can add an airport page or an ordinary page in both languages.

Every page is one folder with two files: `ja.md` (Japanese) and `en.md` (English). Always make both. The language button swaps `/ja/` and `/en/` in the address, so a missing file means a "page not found".

## Add an airport

The example airport is RJXX (例空港 / Example Airport).

![A finished airport page](img/page-overview.png)

### Steps

1. Create these folders (ICAO code in lower case):
   ```
   pages/airports/rjxx/
   pages/airports/rjxx/img/
   pages/airports/rjxx/tables/
   ```
2. Put the cover picture in `pages/airports/rjxx/img/rjxx-cover.jpg`. Use a lower-case file name. A 16:9 picture is best, because the airport cards crop it to 16:9.
3. Create the five files below. There is no `title` line: the site writes the title as `name` and `icao`, "Example Airport (RJXX)".
4. [Send your change](04-preview-and-publish.en.md#send-your-change) and look at the [preview](04-preview-and-publish.en.md#see-the-preview) in both languages.

### `pages/airports/rjxx/ja.md`

```markdown
---
layout: airport
lang: ja
name: "例空港"
icao: RJXX
region: kanto
major: false
cover: /pages/airports/rjxx/img/rjxx-cover.jpg
date: 2026-12-31
---
この記事には、一部筆者の独自研究及び推測が含まれます。
{: .alert}

## グランドハンドリング業者/スポット情報

{% include_relative tables/operators.md %}

## GSX Pro Profile

{% include_relative gsx-profile.md %}
```

### `pages/airports/rjxx/en.md`

```markdown
---
layout: airport
lang: en
name: "Example Airport"
icao: RJXX
region: kanto
major: false
cover: /pages/airports/rjxx/img/rjxx-cover.jpg
date: 2026-12-31
---
This article contains some of the author's own research and speculations.
{: .alert}

## Ground Handling Operators and Spot Information

{% include_relative tables/operators.md %}

## GSX Pro Profile

{% include_relative gsx-profile.md %}
```

### `pages/airports/rjxx/tables/operators.md`

Used by both languages, so the cells hold both. No front matter.

```markdown
| 航空会社<br>Airline | グラハン<br>Ground Handling | 備考<br>Notes |
|---|---|---|
| ANA | ANA | 国内線<br>Domestic |
| JAL | JAL | 国内線<br>Domestic |
{: .fixed}
```

### `pages/airports/rjxx/gsx-profile.md`

Also used by both languages. Replace the values. See [GSX profile file](03-airport-settings.en.md#gsx-profile-file).

```liquid
{% include gsx-profile.html part=include.part
   profile="rjxx-example.ini/.py"
   creator="Scenery creator"
   version="1.0"
   scenery_version="1.0.0+"
   updated="Dec. 31st, 2026"
   scenery="https://example.com/the-scenery"
   download="https://github.com/GroundServicesJP/GroundServicesJP_GSXProfiles" %}
```

### `pages/airports/rjxx/contributors.md`

The people who worked on this airport, one name per line, for both languages. The `- ` in front of a name is optional. No front matter.

```markdown
- Your name
- ろくまる
```

The site adds the "Contributors" section at the end of both pages from this list, so do not write that section in `ja.md` or `en.md`. Write the names without honorifics such as さん: they are the team's own names on the team's own site.

### Where the new airport appears

You do not have to register it anywhere.

| Place | Condition |
|---|---|
| Its own address `/ja/airports/rjxx/` and `/en/airports/rjxx/` | made from the folder name |
| "Airports By Region" list (`/ja/airports/`, `/en/airports/`) | `region` is one of the [region keys](03-airport-settings.en.md#regions) |
| Region page (`/ja/regions/kanto/`) | `region: kanto` |
| "Major Airports" list | `major: true` |
| Search | always |
| Breadcrumb: Home > Airports By Region > region > title | made from `region`, `name` and `icao` |

Lists show the newest `date` first.

![Airport cards on a region page](img/list-cards.png)

The map on the home page is not filled from the pages. See [Map on the home page](03-airport-settings.en.md#map-on-the-home-page).

## Add an ordinary page

Example: a page called `example`.

1. Create `pages/example/` (and `pages/example/img/` if it has pictures).
2. Create `pages/example/ja.md`:
   ```markdown
   ---
   layout: page
   lang: ja
   title: "例のページ"
   permalink: /ja/example/
   date: 2026-12-31
   wide: true
   ---
   本文を書きます。

   ## 見出し

   本文。
   ```
3. Create `pages/example/en.md`:
   ```markdown
   ---
   layout: page
   lang: en
   title: "Example page"
   permalink: /en/example/
   date: 2026-12-31
   wide: true
   ---
   Write the text here.

   ## Heading

   Text.
   ```
4. Link to it from another page: `[Example](/en/example/)`. To put it in the menu, ask a maintainer.

The two `permalink` values must be the same apart from `/ja/` and `/en/`.

`wide: true` removes the side column (menu and search box) and gives the text the full width. Leave the line out to keep the side column.

## Rename or remove a page

To change only the visible title, edit `title` (ordinary page) or `name` (airport). Nothing else changes.

Old addresses are not redirected: after renaming a folder or removing a page, the old address shows "page not found", and the links, menus and link cards that point to it must be changed too. Ask a maintainer before you do either.

## Front matter fields

Front matter is the block between the two `---` lines at the top of a file.

| Field | Used on | Needed? | Allowed values and effect |
|---|---|---|---|
| `layout` | all | required | `airport`, `page`, `home` (home page only), `list` (list pages in `ja/`, `en/`) |
| `lang` | all | required | `ja` or `en`; must match the file |
| `title` | ordinary pages, home, lists | required there | Text in quotes. **Not on an airport**: its title is made from `name` and `icao` |
| `permalink` | ordinary pages, home | required there | `/ja/<name>/` or `/en/<name>/`. **Never set it on an airport** |
| `date` | airports, pages, home | required | `YYYY-MM-DD`, the day of first publication. Do not change it later |
| `name` | airports | required | Airport name without the ICAO code, in the page's language. The title becomes `name (icao)`: `"例空港"` gives "例空港 (RJXX)" |
| `icao` | airports | required | ICAO code in capitals |
| `region` | airports | required | One of the [region keys](03-airport-settings.en.md#regions) |
| `major` | airports | optional | `true` or `false` (default) |
| `cover` | airports | recommended | Picture address starting with `/pages/`. Without it the card is a grey box. Also the picture of link previews on social media |
| `wide` | pages | optional | `true` = no side column |
| `description` | any | optional | One or two sentences for search engines and link previews. Without it: airports get a standard sentence with the title, other pages the first words of the text. Write one for every page that is not an airport |

There is no field for the "updated" date; see [The updated date](03-airport-settings.en.md#the-updated-date).

## Common mistakes

- Only `ja.md` or only `en.md` exists.
- A relative picture path such as `img/x.jpg` in a page. Write `/pages/airports/rjxx/img/x.jpg`.
- Capital letters that differ between the file name and the path (`X.JPG` and `x.jpg`). It can work on your computer and fail online.
- `permalink` or `title` set on an airport page.
- A misspelled `region`: the airport is missing from the region lists.
- `{% include_relative ... %}` naming a file that does not exist: the build fails.
