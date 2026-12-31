# GroundServicesJPサイトマニュアル

[English](00-start.en.md)

このマニュアルは、サイトのページを書く人のためのものです。ページは、グランドハンドリング情報とGSXプロファイルを載せた空港ページが中心で、日本語と英語の両方で書きます。テキストファイルを書いて、プルリクエストとして送ります。GitHubが結果のプレビューを表示し、メンテナーがプルリクエストをマージするとサイトに公開されます。何もインストールする必要はありません。

![空港ページの上部](img/page-overview.png)

## <a id="i-want-to"></a>やりたいことから探す

| やりたいこと | 読むところ |
|---|---|
| 新しい空港を追加する | [空港を追加する](01-add-a-page.ja.md#add-an-airport) |
| 空港以外のページを追加する | [一般ページを追加する](01-add-a-page.ja.md#add-an-ordinary-page) |
| フロントマターの項目の意味を調べる | [フロントマターの項目](01-add-a-page.ja.md#front-matter-fields) |
| 囲み枠、表、画像、吹き出し、動画などを入れる | [特殊な要素](02-special-items.ja.md) |
| GSXプロファイルの値を変える | [GSXプロファイルのファイル](03-airport-settings.ja.md#gsx-profile-file) |
| グランドハンドリング業者やSPOTの表を編集する | [共通の表](03-airport-settings.ja.md#shared-operator-and-spot-tables) |
| 空港の地方を指定する、主要な空港に載せる | [地方](03-airport-settings.ja.md#regions)、[主要な空港](03-airport-settings.ja.md#major-airports) |
| 変更を送ってレビューを受ける | [変更を送る](04-preview-and-publish.ja.md#send-your-change) |
| 公開前に変更を確認する | [プレビューを見る](04-preview-and-publish.ja.md#see-the-preview) |

## <a id="where-things-are"></a>ファイルの場所

書くものはすべて`pages/`フォルダーにあります。1つのページが1つのフォルダーです。

```
pages/
|-- airports/
|   `-- rjfs/                 空港1つ分。フォルダー名は小文字のICAOコード
|       |-- ja.md             日本語のページ
|       |-- en.md             英語のページ
|       |-- gsx-profile.md    GSXプロファイルの値（両方のページで使います）
|       |-- tables/           グランドハンドリング業者とSPOTの表（両方のページで使います）
|       `-- img/              この空港の画像
|-- home/                     トップページ
`-- gsx-handlers/             そのほかのページ: ja.md, en.md, img/
```

リポジトリのそのほかの部分（デザイン、メニュー、ビルドの設定）は、サイト本体です。ページを書くために変更する必要はありません。おかしな点に気づいたら、Issueを作るか、メンテナーに知らせてください。

## <a id="the-work-in-four-steps"></a>作業の流れ（4ステップ）

1. ページのファイルを書く、または変更します：[ページを追加する](01-add-a-page.ja.md)、[特殊な要素](02-special-items.ja.md)、[空港の設定](03-airport-settings.ja.md)。
2. プルリクエストとして送ります：[変更を送る](04-preview-and-publish.ja.md#send-your-change)。プロジェクトのメンバーでない場合は、自分用のリポジトリのコピー（フォーク）を作るところから始めます。
3. 変更からGitHubがビルドするプレビューを確認します：[プレビューを見る](04-preview-and-publish.ja.md#see-the-preview)。
4. メンテナーがレビューしてマージします。数分後にサイトに公開されます。
