# Airport settings

After this file you can change an airport's front matter, GSX profile values and shared tables, and choose its region and whether it is a major airport.

To create a new airport, see [Add an airport](01-add-a-page.en.md#add-an-airport).

## Airport front matter

```yaml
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
```

Keep `icao`, `region`, `major`, `cover` and `date` the same in `ja.md` and `en.md`; only `name` differs by language. The page title is made from `name` and `icao`: "Example Airport (RJXX)". Each field is explained in [Front matter fields](01-add-a-page.en.md#front-matter-fields).

![Top of an airport page](img/page-overview.png)

The cover picture gets a region label that links to the region page. The dates are shown under it.

## The updated date

`date` is the "posted" date. You set it once. The "updated" date is worked out by the site from the history of your files; do not write it yourself.

It is the latest change to any of:

- the page's own file (`ja.md` or `en.md`),
- any file in the `tables/` or `img/` folder beside it,
- any `gsx-profile*.md` file beside it.

| Situation | Date used |
|---|---|
| Change is committed | date of the last commit that changed the file, in Japan time |
| Change not committed yet (local preview) | the file's saved time |

- "Updated" is shown only when it is a different day from `date`.
- Editing only `ja.md` moves only the Japanese page's date. Editing a shared file (table, picture, profile) moves both.
- The `updated="..."` line inside a profile file is separate: it is plain text shown in the summary, and you type it yourself.

## GSX profile file

The "Summary", "Scenery Download" and "Profile Download" sections come from one small file per airport, used by both languages.

![GSX profile sections](img/gsx-profile.png)

`pages/airports/rjxx/gsx-profile.md`:

```liquid
{% include gsx-profile.html part=include.part
   profile="rjxx-example.ini/.py"
   creator="Scenery creator"
   version="1.0"
   scenery_version="1.0.0+"
   original_creator="Original author"
   updated="Dec. 31st, 2026"
   scenery="https://example.com/the-scenery"
   download="https://github.com/GroundServicesJP/GroundServicesJP_GSXProfiles" %}
```

Keep the first line, including `part=include.part`, exactly as it is.

### Keys

Every key is optional. A line or section appears only when it has a value.

| Key | Shows (English label) |
|---|---|
| `profile` | Profile Name |
| `creator` | Scenery Creator |
| `version` | Profile Version |
| `scenery_version` | Supported Scenery Version |
| `original_creator` | Original Profile Creator |
| `updated` | Last Updated |
| `handler` | Handler |
| `handler_version` | Handler Version |
| `handler_updated` | Last Updated (of the handler) |
| `scenery` | link card under "Scenery Download" |
| `download` | link card under "Profile Download" |
| `level` | heading level of the three sections: `3` if not given; `level="4"` for one level lower |

Values may contain Markdown such as backticks, but **not a double quote** (`"`).

When `handler` is given, the summary is split into three groups: profile / profile version / updated, then the three handler lines, then scenery creator / supported version / original creator.

### Show the whole file

In both `ja.md` and `en.md`:

```liquid
{% include_relative gsx-profile.md %}
```

This writes all sections, one after another.

### Show one part at a time

Use this when your own text goes between the sections:

```liquid
{% include_relative gsx-profile.md part="summary" %}

#### Notices to Users

Your text.

{% include_relative gsx-profile.md part="scenery" %}

{% include_relative gsx-profile.md part="download" %}
```

### Headings it prints

Do not type these headings yourself.

| Part | Japanese page | English page | Printed when |
|---|---|---|---|
| `summary` | Summary | Summary | always |
| `scenery` | シーナリー | Scenery Download | `scenery` has a value |
| `download` | プロファイル | Profile Download | `download` has a value |

If a section needs more than one link or extra notes (two sceneries, install steps), leave out `scenery` or `download` in the file and write that section by hand in `ja.md` and `en.md`.

### Several profiles on one page

Make one file per profile, `gsx-profile-<name>.md`, and include each under your own heading. With a `###` heading of your own, add `level="4"` to the files. `pages/airports/rjft/` is a working example:

```markdown
## GSX Pro Profile

### For Creator A's RJXX

{% include_relative gsx-profile-a.md %}

### For Creator B's RJXX

{% include_relative gsx-profile-b.md %}
```

## Shared operator and SPOT tables

Operator and SPOT tables live in `pages/airports/<icao>/tables/`. Edit the file once and both languages change.

```liquid
{% include_relative tables/operators.md %}
```

Names follow this pattern:

| Content | File name |
|---|---|
| Operators (one table) | `operators.md` |
| Operators by section | `operators-domestic-passenger.md`, `operators-international-passenger.md` |
| SPOT information | `spots.md`, `spots-domestic-passenger.md` |

Headings and text around a table stay in `ja.md` / `en.md`. Table syntax: [Tables](02-special-items.en.md#tables).

## Regions

Every airport belongs to one region. Write one of these keys in `region:`, the same in `ja.md` and `en.md`.

| `region:` | Japanese | English |
|---|---|---|
| `hokkaido` | 北海道地方 | Hokkaidō |
| `tohoku` | 東北地方 | Tōhoku |
| `kanto` | 関東地方 | Kantō |
| `chubu` | 中部地方 | Chūbu (Central) |
| `kinki` | 近畿地方 | Kinki (Kansai) |
| `chugoku` | 中国地方 | Chūgoku |
| `shikoku` | 四国地方 | Shikoku |
| `kyushu` | 九州地方 | Kyūshū (and Okinawa) |

To add or rename a region, ask a maintainer.

## Major airports

Set `major: true` in both `ja.md` and `en.md` to put an airport on the "Major Airports" page. Set `false` to take it off.

## Airport cards on list pages

![Airport cards](img/list-cards.png)

A card is built from the airport's front matter:

| Card part | From |
|---|---|
| Picture | `cover` (grey box if none) |
| Label on the picture | `region` |
| Name | `name` and `icao` |
| Dates | `date`, and the updated date when it is another day |

Cards are sorted by `date`, newest first. The "Airports By Region" page groups them by region.

## Map on the home page

The home page shows a Google map, inserted in `pages/home/ja.md` and `pages/home/en.md`:

```liquid
{% include map.html src="https://www.google.com/maps/d/embed?mid=..." width="800" height="800" %}
```

The pins are **not** stored in this repository and are not created from the airport pages. Edit them in Google My Maps with the account that owns the map. Change `src` in both files only to show a different map or a different starting view.

## Common mistakes

- Changing `region` or `major` in one language only.
- A double quote inside a profile value.
- Removing `part=include.part`: `part="summary"` on the page then has no effect.
- Writing a "Summary" heading by hand above the include, which shows it twice.
