# 空港の設定

このファイルでは、空港ページのフロントマター、GSXプロファイルの値、共通の表を変更する方法と、空港の地方や「主要な空港」への掲載を指定する方法を説明します。

新しい空港を作る場合は、[空港を追加する](01-add-a-page.ja.md#add-an-airport)を参照してください。

## <a id="airport-front-matter"></a>空港ページのフロントマター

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

`icao`、`region`、`major`、`cover`、`date`は、`ja.md`と`en.md`で同じ値にします。言語によって変えるのは`name`だけです。ページのタイトルは`name`と`icao`から「Example Airport (RJXX)」の形で作られます。各項目の説明は[フロントマターの項目](01-add-a-page.ja.md#front-matter-fields)にあります。

![空港ページの上部](img/page-overview.png)

カバー画像には、地方のページにリンクする地方名のラベルが付きます。画像の下には日付が表示されます。

## <a id="the-updated-date"></a>更新日

`date`は投稿日で、一度だけ指定します。更新日は、ファイルの変更履歴からサイトが自動で求めるので、自分では書きません。

更新日は、次のファイルに加えられた変更のうち、最も新しいものの日付です。

- ページ自体のファイル（`ja.md`か`en.md`）
- 同じフォルダーにある`tables/`と`img/`の中のすべてのファイル
- 同じフォルダーにあるすべての`gsx-profile*.md`ファイル

| 状況 | 使われる日付 |
|---|---|
| 変更をコミット済み | そのファイルを変更した最後のコミットの日付（日本時間） |
| 変更が未コミット（手元のプレビュー） | ファイルを保存した日時 |

- 更新日は、`date`と違う日の場合にだけ表示されます。
- `ja.md`だけを編集すると、日本語ページの更新日だけが変わります。共通のファイル（表、画像、プロファイル）を編集すると、両方が変わります。
- プロファイルのファイル内の`updated="..."`の行は、これとは別のものです。「Summary」の欄にそのまま表示される文字列なので、自分で入力します。

## <a id="gsx-profile-file"></a>GSXプロファイルのファイル

「Summary」「シーナリー」「プロファイル」の各セクションは、空港ごとの小さなファイル1つから作られます。このファイルは日英の両方で使います。

![GSXプロファイルの各セクション](img/gsx-profile.png)

`pages/airports/rjxx/gsx-profile.md`の例です。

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

1行目は、`part=include.part`も含めて、このまま変えないでください。

### <a id="keys"></a>キー

どのキーも省略できます。値を指定した行やセクションだけが表示されます。

| キー | 表示される内容（英語版のラベル） |
|---|---|
| `profile` | Profile Name |
| `creator` | Scenery Creator |
| `version` | Profile Version |
| `scenery_version` | Supported Scenery Version |
| `original_creator` | Original Profile Creator |
| `updated` | Last Updated |
| `handler` | Handler |
| `handler_version` | Handler Version |
| `handler_updated` | Last Updated（Handlerの更新日） |
| `scenery` | 「Scenery Download」の下のリンクカード |
| `download` | 「Profile Download」の下のリンクカード |
| `level` | 3つのセクションの見出しレベル。省略すると`3`。1段下げるには`level="4"` |

値にはバッククォートなどのMarkdownを使えますが、**二重引用符**（`"`）は使えません。

`handler`を指定すると、「Summary」は3つのグループに分かれます。順に、プロファイル名・プロファイルバージョン・最終更新日、Handlerの3行、シーナリー作者・対応シーナリーバージョン・元プロファイル作者です。

### <a id="show-the-whole-file"></a>ファイル全体を表示する

`ja.md`と`en.md`の両方に、次のように書きます。

```liquid
{% include_relative gsx-profile.md %}
```

すべてのセクションが順に表示されます。

### <a id="show-one-part-at-a-time"></a>部分ごとに表示する

セクションの間に自分の文章を入れる場合は、この書き方を使います。

```liquid
{% include_relative gsx-profile.md part="summary" %}

#### Notices to Users

Your text.

{% include_relative gsx-profile.md part="scenery" %}

{% include_relative gsx-profile.md part="download" %}
```

### <a id="headings-it-prints"></a>自動で出力される見出し

次の見出しは自分で入力しないでください。

| 部分 | 日本語ページ | 英語ページ | 出力される条件 |
|---|---|---|---|
| `summary` | Summary | Summary | 常に出力 |
| `scenery` | シーナリー | Scenery Download | `scenery`に値がある |
| `download` | プロファイル | Profile Download | `download`に値がある |

1つのセクションに複数のリンクや補足が必要な場合（シーナリーが2つある、導入手順があるなど）は、このファイルの`scenery`か`download`を省略し、そのセクションを`ja.md`と`en.md`に手書きします。

### <a id="several-profiles-on-one-page"></a>1つのページに複数のプロファイルを載せる

プロファイルごとに`gsx-profile-<name>.md`というファイルを作り、それぞれを自分で付けた見出しの下で読み込みます。自分で`###`の見出しを付ける場合は、各ファイルに`level="4"`を追加します。実際の例は`pages/airports/rjft/`にあります。

```markdown
## GSX Pro Profile

### For Creator A's RJXX

{% include_relative gsx-profile-a.md %}

### For Creator B's RJXX

{% include_relative gsx-profile-b.md %}
```

## <a id="shared-operator-and-spot-tables"></a>グランドハンドリング業者とSPOTの共通の表

グランドハンドリング業者とSPOTの表は、`pages/airports/<icao>/tables/`にあります。このファイルを一度編集すれば、日英の両方に反映されます。

```liquid
{% include_relative tables/operators.md %}
```

ファイル名は次のように付けます。

| 内容 | ファイル名 |
|---|---|
| グランドハンドリング業者（表が1つ） | `operators.md` |
| グランドハンドリング業者（区分ごと） | `operators-domestic-passenger.md`、`operators-international-passenger.md` |
| SPOT情報 | `spots.md`、`spots-domestic-passenger.md` |

表の前後の見出しや文章は、`ja.md` / `en.md`に書きます。表の書き方は[表](02-special-items.ja.md#tables)を参照してください。

## <a id="regions"></a>地方

空港は必ず1つの地方に属します。`region:`には次のキーのいずれかを書き、`ja.md`と`en.md`で同じ値にします。

| `region:` | 日本語 | 英語 |
|---|---|---|
| `hokkaido` | 北海道地方 | Hokkaidō |
| `tohoku` | 東北地方 | Tōhoku |
| `kanto` | 関東地方 | Kantō |
| `chubu` | 中部地方 | Chūbu (Central) |
| `kinki` | 近畿地方 | Kinki (Kansai) |
| `chugoku` | 中国地方 | Chūgoku |
| `shikoku` | 四国地方 | Shikoku |
| `kyushu` | 九州地方 | Kyūshū (and Okinawa) |

地方を追加したり名前を変えたりしたい場合は、メンテナーに相談してください。

## <a id="major-airports"></a>主要な空港

空港を「主要な空港」ページに載せるには、`ja.md`と`en.md`の両方で`major: true`を指定します。外すには`false`にします。

## <a id="airport-cards-on-list-pages"></a>一覧ページの空港カード

![空港のカード](img/list-cards.png)

カードは空港ページのフロントマターから作られます。

| カードの部分 | 元になる情報 |
|---|---|
| 画像 | `cover`（指定がなければ灰色の枠） |
| 画像上のラベル | `region` |
| 名前 | `name`と`icao` |
| 日付 | `date`と、別の日の場合は更新日 |

カードは`date`の新しい順に並びます。「地方別」ページでは地方ごとにまとめて表示します。

## <a id="map-on-the-home-page"></a>トップページの地図

トップページにはGoogleの地図を表示しています。地図は`pages/home/ja.md`と`pages/home/en.md`で次のように埋め込んでいます。

```liquid
{% include map.html src="https://www.google.com/maps/d/embed?mid=..." width="800" height="800" %}
```

地図のピンはこのリポジトリには保存されておらず、空港ページから自動で作られることもありません。ピンは、地図を所有するアカウントでGoogle My Mapsから編集します。両方のファイルの`src`を変えるのは、別の地図を表示する場合や、最初に表示する範囲を変える場合だけです。

## <a id="common-mistakes"></a>よくある間違い

- `region`や`major`を片方の言語でしか変えていない。
- プロファイルの値の中に二重引用符がある。
- `part=include.part`を削除している。ページ側で`part="summary"`を指定しても効かなくなります。
- includeの上に「Summary」の見出しを手書きしている。見出しが2回表示されます。
