# ページを追加する

このファイルでは、空港ページや一般ページを日英両方で追加する方法を説明します。

1つのページは1つのフォルダーで、中に`ja.md`（日本語）と`en.md`（英語）の2つのファイルがあります。必ず両方を作ります。言語切替ボタンはアドレスの`/ja/`と`/en/`を入れ替えるだけなので、片方のファイルがないと「ページが見つかりません」になります。

## <a id="add-an-airport"></a>空港を追加する

例として、RJXX（例空港 / Example Airport）という空港を使います。

![完成した空港ページ](img/page-overview.png)

### <a id="steps"></a>手順

1. 次のフォルダーを作ります（ICAOコードは小文字）。
   ```
   pages/airports/rjxx/
   pages/airports/rjxx/img/
   pages/airports/rjxx/tables/
   ```
2. カバー画像を`pages/airports/rjxx/img/rjxx-cover.jpg`に置きます。ファイル名は小文字にします。空港のカードでは画像が16:9に切り抜かれるため、16:9の画像が最適です。
3. 下の5つのファイルを作ります。`title`の行はありません。タイトルは`name`と`icao`から「Example Airport (RJXX)」の形で自動的に作られます。
4. [変更を送り](04-preview-and-publish.ja.md#send-your-change)、[プレビュー](04-preview-and-publish.ja.md#see-the-preview)を日英両方で確認します。

### <a id="pagesairportsrjxxjamd"></a>`pages/airports/rjxx/ja.md`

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

### <a id="pagesairportsrjxxenmd"></a>`pages/airports/rjxx/en.md`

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

### <a id="pagesairportsrjxxtablesoperatorsmd"></a>`pages/airports/rjxx/tables/operators.md`

日英の両方のページで使うため、セルには両方の言語を書きます。フロントマターは付けません。

```markdown
| 航空会社<br>Airline | グラハン<br>Ground Handling | 備考<br>Notes |
|---|---|---|
| ANA | ANA | 国内線<br>Domestic |
| JAL | JAL | 国内線<br>Domestic |
{: .fixed}
```

### <a id="pagesairportsrjxxgsx-profilemd"></a>`pages/airports/rjxx/gsx-profile.md`

これも日英の両方で使います。値は実際のものに書き換えます。詳しくは[GSXプロファイルのファイル](03-airport-settings.ja.md#gsx-profile-file)を参照してください。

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

### <a id="pagesairportsrjxxcontributorsmd"></a>`pages/airports/rjxx/contributors.md`

この空港の制作に関わった人を、1行に1人ずつ書きます。日英の両方のページで使います。名前の前の`- `は、あってもなくてもかまいません。フロントマターは付けません。

```markdown
- Your name
- ろくまる
```

サイトがこの一覧から、両方のページの末尾に「Contributors」の節を追加します。`ja.md`や`en.md`にはこの節を書かないでください。チームのサイトに載せるチームのメンバーの名前なので、「さん」などの敬称は付けずに書きます。

### <a id="where-the-new-airport-appears"></a>新しい空港が表示される場所

空港をどこかに登録する必要はありません。

| 場所 | 条件 |
|---|---|
| 空港ページのアドレス`/ja/airports/rjxx/`と`/en/airports/rjxx/` | フォルダー名から作られる |
| 「地方別」の一覧（`/ja/airports/`、`/en/airports/`） | `region`が[地方のキー](03-airport-settings.ja.md#regions)のいずれかである |
| 地方のページ（`/ja/regions/kanto/`） | `region: kanto` |
| 「主要な空港」の一覧 | `major: true` |
| 検索 | 常に表示 |
| パンくずリスト：ホーム > 地方別 > 地方 > タイトル | `region`、`name`、`icao`から作られる |

一覧には`date`の新しい順に並びます。

![地方のページに並ぶ空港のカード](img/list-cards.png)

トップページの地図には、空港ページの内容は自動で反映されません。[トップページの地図](03-airport-settings.ja.md#map-on-the-home-page)を参照してください。

## <a id="add-an-ordinary-page"></a>一般ページを追加する

例として、`example`というページを作ります。

1. `pages/example/`を作ります（画像を使う場合は`pages/example/img/`も作ります）。
2. `pages/example/ja.md`を作ります。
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
3. `pages/example/en.md`を作ります。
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
4. ほかのページから`[Example](/en/example/)`のようにリンクします。メニューに載せたい場合は、メンテナーに相談してください。

2つの`permalink`の値は、`/ja/`と`/en/`の部分を除いて同じにします。

`wide: true`を指定すると、サイドバー（メニューと検索欄）がなくなり、本文が全幅で表示されます。サイドバーを残す場合は、この行を書きません。

## <a id="rename-or-remove-a-page"></a>ページの名前の変更と削除

画面に表示されるタイトルだけを変えるには、`title`（一般ページ）か`name`（空港）を編集します。ほかは何も変わりません。

古いアドレスからの転送はありません。フォルダー名を変えたりページを削除したりすると、古いアドレスは「ページが見つかりません」になり、そのページを指すリンク、メニュー、リンクカードも直す必要があります。どちらの場合も、作業の前にメンテナーに相談してください。

## <a id="front-matter-fields"></a>フロントマターの項目

フロントマターとは、ファイルの先頭にある2つの`---`の行で挟まれた部分です。

| 項目 | 使うページ | 必須かどうか | 指定できる値と効果 |
|---|---|---|---|
| `layout` | すべて | 必須 | `airport`、`page`、`home`（トップページのみ）、`list`（`ja/`、`en/`の一覧ページ） |
| `lang` | すべて | 必須 | `ja`か`en`。ファイルの言語と合わせる |
| `title` | 一般ページ、トップページ、一覧ページ | 左記のページでは必須 | 引用符で囲んだ文字列。**空港ページには書かない**。空港ページのタイトルは`name`と`icao`から作られる |
| `permalink` | 一般ページ、トップページ | 左記のページでは必須 | `/ja/<name>/`か`/en/<name>/`。**空港ページには絶対に指定しない** |
| `date` | 空港ページ、一般ページ、トップページ | 必須 | `YYYY-MM-DD`形式の初回公開日。あとから変えない |
| `name` | 空港ページ | 必須 | ICAOコードを含まない空港名を、ページの言語で書く。タイトルは`name (icao)`の形になり、`"例空港"`なら「例空港 (RJXX)」になる |
| `icao` | 空港ページ | 必須 | 大文字のICAOコード |
| `region` | 空港ページ | 必須 | [地方のキー](03-airport-settings.ja.md#regions)のいずれか |
| `major` | 空港ページ | 任意 | `true`か`false`（省略時は`false`） |
| `cover` | 空港ページ | 推奨 | `/pages/`で始まる画像のアドレス。指定しないとカードは灰色の枠になる。SNSのリンクプレビューにもこの画像が使われる |
| `wide` | 一般ページ | 任意 | `true`でサイドバーなし |
| `description` | どのページでも | 任意 | 検索エンジンやリンクプレビュー向けの1～2文の説明。省略した場合、空港ページはタイトル入りの定型文、そのほかのページは本文の冒頭が使われる。空港以外のページには必ず書く |

更新日を指定する項目はありません。[更新日](03-airport-settings.ja.md#the-updated-date)を参照してください。

## <a id="common-mistakes"></a>よくある間違い

- `ja.md`か`en.md`の片方しかない。
- ページ内の画像を`img/x.jpg`のような相対パスで指定している。`/pages/airports/rjxx/img/x.jpg`のように書きます。
- ファイル名とパスで大文字と小文字が違う（`X.JPG`と`x.jpg`）。自分のパソコンでは表示できても、公開したサイトでは表示できないことがあります。
- 空港ページに`permalink`や`title`を指定している。
- `region`のつづりが間違っている。その空港は地方別の一覧に表示されません。
- `{% include_relative ... %}`で、存在しないファイルを指定している。ビルドが失敗します。
