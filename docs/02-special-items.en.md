# Special items

After this file you can put any special item into a page body. Copy the example, change the words.

Contents: [Line breaks](#line-breaks) · [Boxes](#alert-information-and-question-boxes) · [Speech bubbles](#speech-bubbles) · [Tables](#tables) · [Images](#images) · [Side by side](#side-by-side) · [Link card](#link-card) · [Button](#button) · [Circled numbers](#numbered-list-with-circled-numbers) · [Markers and colours](#markers-and-coloured-text) · [Quotations](#quotations) · [Code](#code) · [Headings](#headings-and-the-contents-box) · [Video, map, X](#youtube-google-maps-and-x)

Two ideas used everywhere:

- A line such as `{: .alert}` **directly under** a block (no empty line between) changes how that block looks.
- A line starting with `{% include ... %}` inserts a ready-made building block. Put it on its own line with an empty line before and after.

## Line breaks

A line break in the file is a line break on the page. An empty line starts a new paragraph.

```markdown
This is the first line.
This is the second line of the same paragraph.

This is a new paragraph.
```

## Alert, information and question boxes

![Alert box](img/box-alert.png)
![Information box](img/box-info.png)
![Question box](img/box-question.png)

```markdown
This article contains some of the author's own research and speculations.
{: .alert}

This is an information box.
It can have several lines.
{: .info}

Is this a question box?
{: .question}
```

- A box holds one paragraph. For an empty line inside a box, end the line before it with `<br>`:
  ```markdown
  First part.<br>
  Second part, after an empty line.
  {: .info}
  ```

## Speech bubbles

![Speech bubbles](img/speech.png)

```markdown
JAL123
: Tokyo Ground, JAL123, request pushback.
{: .pilot}

Tokyo Ground
: JAL123, pushback approved, runway 29.
{: .tower}

Tokyo Tower
: A tower bubble with the icon on the left.
{: .tower .left}

&nbsp;
: A bubble without a speaker name.
{: .pilot}
```

| Line | Icon | Side |
|---|---|---|
| `{: .pilot}` | cockpit | left |
| `{: .tower}` | tower | right |
| `{: .tower .left}` | tower | left |

- First line: the speaker. Second line: `: ` and the words. Further lines directly under it stay in the same bubble.
- Separate bubbles with an empty line.

## Tables

![Table](img/table.png)

The first row is the header.

```markdown
| Airline | Spot | Notes |
|---|---|---|
| ANA | 22 | Domestic |
| JAL | 21 | Domestic<br>Suspended |
{: .center}

*Caption under the table*
{: .caption}
```

| Option | Where | Effect |
|---|---|---|
| (nothing) | | plain table |
| `{: .center}` | line under the last row | centres the cells |
| `{: .fixed}` | line under the last row | full width, equal column widths |
| `*text*` then `{: .caption}` | after the table, after an empty line | small caption |

- Line break in a cell: `<br>`. A `|` character in a cell: `\|`.
- Keep the divider row as `|---|---|`, without colons.
- Narrow screens scroll wide tables sideways.

### Shared table files

A table that both languages need is written once, in the airport's `tables/` folder, with cells in both languages. The file holds only the table and its class line, no front matter.

`pages/airports/rjxx/tables/spots.md`:

```markdown
| スポット<br>Spot | 備考<br>Notes |
|---|---|
| 1 | 国内線<br>Domestic |
{: .center}
```

In both `ja.md` and `en.md`, where the table belongs:

```liquid
{% include_relative tables/spots.md %}
```

## Images

![Image with a caption](img/image-caption.png)

Put the file in the page's `img/` folder and use the full address from the site root.

```markdown
![Apron seen from the terminal](/pages/airports/rjxx/img/apron.jpg)
*Source: RJXX AD 2.24*

![VDGS](/pages/airports/rjxx/img/vdgs.png){: .shadow .center width="240"}

[![Chart](/pages/airports/rjxx/img/chart.jpg){: .shadow}](/pages/airports/rjxx/img/chart.jpg)
*Click to enlarge*
```

| To get | Write |
|---|---|
| a caption | an italic line `*...*` directly under the image |
| a shadow | `{: .shadow}` right after the image |
| a centred image | `{: .center}` |
| a fixed width | `{: width="240"}` (pixels) |
| click to enlarge | wrap the image in a link to the image file: `[![alt](file)](file)` |

- Combine options in one pair of braces: `{: .shadow .center}`.
- Without a width, a large image shrinks to the text column. Only linked images enlarge on click; `Esc` or a click closes the large view.
- Give each image its own paragraph. The text in `[...]` describes the picture for readers who cannot see it.
- The build adds each picture's size and delays loading of pictures further down the page; you do not write `height`.
- Keep pictures small in file size. Photos: JPEG around 1600 px wide.
- To show movement, use a short MP4 video without sound instead of an animated GIF, and write it like an image: `![](/pages/airports/rjxx/img/pushback.mp4)`. It plays by itself in a loop, as a GIF does, and the file is far smaller: a clip of a few seconds should stay under 5 MB.

## Side by side

![Image beside text](img/side-by-side.png)

A list with `{: .side}` under it shows its items next to each other, without bullets.

```markdown
- ![Spot 14](/pages/airports/rjxx/img/spot14.jpg)
- Aircraft with a wingspan of 36 m or less
  park on the **solid line**.

  A second paragraph, indented two spaces.
{: .side style="--media-w:40%"}
```

- Two items: picture beside text. `--media-w` sets the width of the first one (default 50%).
- Three or more items: columns. Two images as two items make a small gallery.
- On phones the items are stacked.
- A speech bubble can be an item (indent its lines two spaces):
  ```markdown
  - ![Long pushback](/pages/airports/rjxx/img/long_pb.jpg)
  - &nbsp;
    : JAL123, pushback approved, face north.
    {: .tower .left}
  {: .side}
  ```

## Link card

![Link card](img/linkcard.png)

Give only the address. Title, description and picture are filled in automatically.

```liquid
{% include linkcard.html url="https://secure.simmarket.com/snj-sim-saga-airport-msfs.phtml" %}

{% include linkcard.html url="/en/airports/rjfs/" %}
```

| Address | What the card shows |
|---|---|
| A page of this site (starts with `/`) | that page's title and cover picture. Use `/ja/...` in `ja.md`, `/en/...` in `en.md` |
| Another website | title, description and picture read from that page, plus its domain; opens in a new tab |

The site reads the other website by itself when it is built; you write and save nothing for it. After that it keeps the card for some weeks before it reads the website again, so a new title or picture over there shows up late. If a card shows only the address in the [preview](04-preview-and-publish.en.md#see-the-preview), that website could not be read: check the address. If the address is right, the website did not answer this time, and the card is tried again with every build.

To correct one card only, add any of these:

```liquid
{% include linkcard.html url="https://example.com/page" title="My title" desc="My description" image="/pages/airports/rjxx/img/card.jpg" %}
```

A plain link is just `[text](https://example.com/)`. Links to other sites open in a new tab.

## Button

![Button](img/button.png)

```markdown
[Join GSJP Discord](https://discord.gg/NaBKFmy3hW){: .btn}
```

Put it alone in its own paragraph.

## Numbered list with circled numbers

![Circled numbers](img/list-enclosed.png)

```markdown
1. First step
2. Second step
{: .enclosed}
```

Without `{: .enclosed}` it is a normal numbered list. `- item` makes a bulleted list; indent two spaces for a sub-item.

## Markers and coloured text

![Markers and coloured text](img/marks.png)

```markdown
<mark>yellow marker</mark> <mark class="red">red marker</mark> <mark class="blue">blue marker</mark> <mark class="full">full highlight</mark>

<span class="red">red text</span> **green bold**{: .green} **blue bold**{: .blue} <span style="color:#292ac7">any colour</span>

**bold** *italic* ~~struck~~ <u>underline</u> x<sup>2</sup>
```

## Quotations

![Quotation with a source](img/quote.png)

```markdown
> When an aircraft intends to use De-icing Apron, prior coordination is required.
>
> <cite>RJXX AD 2.20.2.5</cite>
```

Keep the line with only `>` before `<cite>`. A translation goes below the quotation as normal text.

## Code

Use backticks for file names and commands:

```markdown
Install `rjxx-example.ini` in **`%APPDATA%\Virtuali\GSX\MSFS`**.
```

To show `{%` or `{{` as text, wrap it so it is not run:

```liquid
{% raw %}{% this is shown as text %}{% endraw %}
```

## Headings and the contents box

![Headings](img/headings.png)

```markdown
## Section (numbered automatically)

### Subsection

#### Small heading

##### Smallest heading

## Section without a number
{: .plain}
```

- Do not type numbers; `##` headings are numbered for you. Do not use a single `#` (the page title comes from `title`).

![Contents box](img/contents-box.png)

The contents box is automatic. It appears before the first `##` when the page has at least one `##` and more than one heading.

## YouTube, Google Maps and X

```liquid
{% include youtube.html id="EyfZq5Vb9zA" %}

{% include youtube.html id="EyfZq5Vb9zA" start="138" %}

{% include map.html src="https://www.google.com/maps/d/embed?mid=YOUR_MAP_ID" width="800" height="600" %}

{% include tweet.html url="https://twitter.com/user/status/1234567890" %}

{% include x-follow.html user="GSJPINFO" %}
```

| Include | Values |
|---|---|
| `youtube.html` | `id`: the code after `v=` in the video address. `start` (optional): seconds |
| `map.html` | `src`: the embed address from Google Maps (the `src="..."` value). `width`, `height` (optional, default 800 and 600): they set the largest width and the shape |
| `tweet.html` | `url`: address of the post. Any other X address (an account, for example) gives a tile that links to it |
| `x-follow.html` | `user`: account name without `@` |

## Common mistakes

- An empty line between a block and its `{: ... }` line: the style is not applied.
- No empty line before or after an `{% include %}` line.
- A space missing after the colon in a speech bubble (`:words` instead of `: words`).
- Typing numbers in `##` headings, which gives "1. 1. Title".
- Starting a normal line with `#`, `-` or `1.`. Put a backslash in front: `\- not a list`.
