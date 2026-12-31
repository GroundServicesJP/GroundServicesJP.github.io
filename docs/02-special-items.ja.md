# 特殊な要素

このファイルを読むと、ページの本文にどの特殊な要素でも入れられるようになります。例をコピーして、文言を書き換えるだけです。

目次：[改行](#line-breaks) · [ボックス](#alert-information-and-question-boxes) · [吹き出し](#speech-bubbles) · [表](#tables) · [画像](#images) · [横並び](#side-by-side) · [リンクカード](#link-card) · [ボタン](#button) · [丸数字](#numbered-list-with-circled-numbers) · [マーカーと色付き文字](#markers-and-coloured-text) · [引用](#quotations) · [コード](#code) · [見出し](#headings-and-the-contents-box) · [動画・地図・X](#youtube-google-maps-and-x)

どの要素にも共通する考え方が2つあります。

- ブロックの**すぐ下**（間に空行を入れない）に`{: .alert}`のような行を書くと、そのブロックの見た目が変わります。
- `{% include ... %}`で始まる行は、あらかじめ用意された部品を差し込みます。この行は単独で書き、前後に空行を入れます。

## <a id="line-breaks"></a>改行

ファイル内の改行は、そのままページ上の改行になります。空行を入れると、新しい段落になります。

```markdown
This is the first line.
This is the second line of the same paragraph.

This is a new paragraph.
```

## <a id="alert-information-and-question-boxes"></a>アラートボックス・情報ボックス・質問ボックス

![アラートボックス](img/box-alert.png)
![情報ボックス](img/box-info.png)
![質問ボックス](img/box-question.png)

```markdown
This article contains some of the author's own research and speculations.
{: .alert}

This is an information box.
It can have several lines.
{: .info}

Is this a question box?
{: .question}
```

- 1つのボックスに入るのは、1つの段落です。ボックス内に空行を入れたいときは、空行の前の行の末尾に`<br>`を書きます。
  ```markdown
  First part.<br>
  Second part, after an empty line.
  {: .info}
  ```

## <a id="speech-bubbles"></a>吹き出し

![吹き出し](img/speech.png)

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

| 行 | アイコン | 位置 |
|---|---|---|
| `{: .pilot}` | コックピット | 左 |
| `{: .tower}` | 管制塔 | 右 |
| `{: .tower .left}` | 管制塔 | 左 |

- 1行目に話者、2行目に`: `と言葉を書きます。そのすぐ下に続けて書いた行は、同じ吹き出しに入ります。
- 吹き出しと吹き出しの間は、空行で区切ります。

## <a id="tables"></a>表

![表](img/table.png)

最初の行が見出し行になります。

```markdown
| Airline | Spot | Notes |
|---|---|---|
| ANA | 22 | Domestic |
| JAL | 21 | Domestic<br>Suspended |
{: .center}

*Caption under the table*
{: .caption}
```

| 指定 | 書く場所 | 効果 |
|---|---|---|
| （指定なし） | | 通常の表 |
| `{: .center}` | 最後の行のすぐ下 | セルの内容を中央に揃える |
| `{: .fixed}` | 最後の行のすぐ下 | 表を全幅にして、列の幅を均等にする |
| `*text*`と`{: .caption}` | 表の後に空行を入れて、その下 | 小さいキャプションを付ける |

- セル内の改行は`<br>`、セル内の`|`の文字は`\|`と書きます。
- 区切りの行は、コロンを付けずに`|---|---|`の形にします。
- 画面が狭いときは、幅の広い表は横にスクロールできます。

### <a id="shared-table-files"></a>共通の表ファイル

日本語と英語の両方のページで使う表は、空港の`tables/`フォルダーに一度だけ書きます。セルには両方の言語を書きます。このファイルには表とクラス指定の行だけを書き、フロントマターは入れません。

`pages/airports/rjxx/tables/spots.md`：

```markdown
| スポット<br>Spot | 備考<br>Notes |
|---|---|
| 1 | 国内線<br>Domestic |
{: .center}
```

`ja.md`と`en.md`の両方で、表を入れたい場所に次のように書きます。

```liquid
{% include_relative tables/spots.md %}
```

## <a id="images"></a>画像

![キャプション付きの画像](img/image-caption.png)

ファイルはそのページの`img/`フォルダーに置き、サイトのルートから始まるパス（`/pages/...`）で指定します。

```markdown
![Apron seen from the terminal](/pages/airports/rjxx/img/apron.jpg)
*Source: RJXX AD 2.24*

![VDGS](/pages/airports/rjxx/img/vdgs.png){: .shadow .center width="240"}

[![Chart](/pages/airports/rjxx/img/chart.jpg){: .shadow}](/pages/airports/rjxx/img/chart.jpg)
*Click to enlarge*
```

| やりたいこと | 書き方 |
|---|---|
| キャプションを付ける | 画像のすぐ下に、斜体の行`*...*`を書く |
| 影を付ける | 画像の直後に`{: .shadow}`を書く |
| 画像を中央に置く | `{: .center}` |
| 幅を固定する | `{: width="240"}`（単位はピクセル） |
| クリックで拡大できるようにする | 画像を、その画像ファイルへのリンクで囲む（`[![alt](file)](file)`） |

- 複数の指定は、1組の波かっこにまとめて書きます（例：`{: .shadow .center}`）。
- 幅を指定しない場合、大きい画像は本文の幅に合わせて縮小されます。クリックで拡大できるのは、リンクを付けた画像だけです。拡大表示は、`Esc`キーかクリックで閉じます。
- 画像は1つずつ別の段落にします。`[...]`内の文章は、画像が見えない読者に向けた説明です。
- ビルドのときに各画像のサイズが追加され、ページの下の方にある画像は後から読み込まれるようになります。`height`を書く必要はありません。
- 画像のファイルサイズは小さくします。写真は、幅1600px程度のJPEGが目安です。
- 動きを見せたいときは、アニメーションGIFではなく、音声なしの短いMP4動画を使い、画像と同じ書き方で書きます（例：`![](/pages/airports/rjxx/img/pushback.mp4)`）。GIFと同じように自動でループ再生され、ファイルサイズはGIFよりはるかに小さくなります。数秒の動画なら、5MB未満が目安です。

## <a id="side-by-side"></a>横並び

![文章と横並びにした画像](img/side-by-side.png)

リストのすぐ下に`{: .side}`を書くと、行頭の記号がなくなり、項目が横に並びます。

```markdown
- ![Spot 14](/pages/airports/rjxx/img/spot14.jpg)
- Aircraft with a wingspan of 36 m or less
  park on the **solid line**.

  A second paragraph, indented two spaces.
{: .side style="--media-w:40%"}
```

- 項目が2つの場合は、画像と文章が横に並びます。`--media-w`で1つ目の項目の幅を指定します（指定しなければ50%）。
- 項目が3つ以上の場合は、段組みになります。画像2枚を2つの項目にすると、小さなギャラリーになります。
- スマートフォンでは、項目は縦に並びます。
- 吹き出しも項目にできます（吹き出しの各行は、半角スペース2つ分字下げします）。
  ```markdown
  - ![Long pushback](/pages/airports/rjxx/img/long_pb.jpg)
  - &nbsp;
    : JAL123, pushback approved, face north.
    {: .tower .left}
  {: .side}
  ```

## <a id="link-card"></a>リンクカード

![リンクカード](img/linkcard.png)

指定するのはアドレスだけです。タイトル、説明、画像は自動で入ります。

```liquid
{% include linkcard.html url="https://secure.simmarket.com/snj-sim-saga-airport-msfs.phtml" %}

{% include linkcard.html url="/en/airports/rjfs/" %}
```

| アドレス | カードに表示される内容 |
|---|---|
| このサイト内のページ（`/`で始まる） | そのページのタイトルとカバー画像。`ja.md`では`/ja/...`、`en.md`では`/en/...`を指定する |
| 外部のサイト | そのページから読み取ったタイトル、説明、画像と、ドメイン名。リンクは新しいタブで開く |

外部のサイトの情報は、ビルドのときにサイトが自動で読み取ります。そのために書いたり保存したりするものはありません。一度読み取ったカードは数週間そのまま使われ、その後に読み取り直されます。そのため、相手のサイトでタイトルや画像が変わっても、反映されるまでに時間がかかります。[プレビュー](04-preview-and-publish.ja.md#see-the-preview)でカードにアドレスしか表示されない場合は、そのサイトを読み取れていません。アドレスを確認してください。アドレスが正しい場合は、そのときに相手のサイトから応答がなかったということです。カードはビルドのたびに読み取り直されます。

特定のカード1つだけを修正するには、次の指定のうち必要なものを追加します。

```liquid
{% include linkcard.html url="https://example.com/page" title="My title" desc="My description" image="/pages/airports/rjxx/img/card.jpg" %}
```

通常のリンクは、`[text](https://example.com/)`と書くだけです。外部サイトへのリンクは新しいタブで開きます。

## <a id="button"></a>ボタン

![ボタン](img/button.png)

```markdown
[Join GSJP Discord](https://discord.gg/NaBKFmy3hW){: .btn}
```

ボタンは、それだけで1つの段落にします。

## <a id="numbered-list-with-circled-numbers"></a>丸数字の番号付きリスト

![丸数字](img/list-enclosed.png)

```markdown
1. First step
2. Second step
{: .enclosed}
```

`{: .enclosed}`を付けなければ、通常の番号付きリストになります。`- item`と書くと箇条書きになります。下の階層の項目は、半角スペース2つ分字下げします。

## <a id="markers-and-coloured-text"></a>マーカーと色付き文字

![マーカーと色付き文字](img/marks.png)

```markdown
<mark>yellow marker</mark> <mark class="red">red marker</mark> <mark class="blue">blue marker</mark> <mark class="full">full highlight</mark>

<span class="red">red text</span> **green bold**{: .green} **blue bold**{: .blue} <span style="color:#292ac7">any colour</span>

**bold** *italic* ~~struck~~ <u>underline</u> x<sup>2</sup>
```

## <a id="quotations"></a>引用

![出典付きの引用](img/quote.png)

```markdown
> When an aircraft intends to use De-icing Apron, prior coordination is required.
>
> <cite>RJXX AD 2.20.2.5</cite>
```

`<cite>`の前にある、`>`だけの行は消さないでください。翻訳を付ける場合は、引用の下に通常の文章として書きます。

## <a id="code"></a>コード

ファイル名やコマンドは、バッククォートで囲みます。

```markdown
Install `rjxx-example.ini` in **`%APPDATA%\Virtuali\GSX\MSFS`**.
```

`{%`や`{{`を文字として表示するには、実行されないように次のように囲みます。

```liquid
{% raw %}{% this is shown as text %}{% endraw %}
```

## <a id="headings-and-the-contents-box"></a>見出しと目次

![見出し](img/headings.png)

```markdown
## Section (numbered automatically)

### Subsection

#### Small heading

##### Smallest heading

## Section without a number
{: .plain}
```

- `##`の見出しには番号が自動で付くので、番号は入力しないでください。`#`が1つだけの見出しは使わないでください（ページのタイトルは`title`から作られます）。

![目次](img/contents-box.png)

目次は自動で作られます。ページに`##`の見出しが1つ以上あり、見出しが全部で2つ以上あるときに、最初の`##`の前に表示されます。

## <a id="youtube-google-maps-and-x"></a>YouTube・Google Maps・X

```liquid
{% include youtube.html id="EyfZq5Vb9zA" %}

{% include youtube.html id="EyfZq5Vb9zA" start="138" %}

{% include map.html src="https://www.google.com/maps/d/embed?mid=YOUR_MAP_ID" width="800" height="600" %}

{% include tweet.html url="https://twitter.com/user/status/1234567890" %}

{% include x-follow.html user="GSJPINFO" %}
```

| include | 指定する値 |
|---|---|
| `youtube.html` | `id`：動画のアドレスの`v=`より後ろの文字列。`start`（省略可）：開始位置（秒） |
| `map.html` | `src`：Google Mapsの埋め込み用アドレス（`src="..."`の値）。`width`、`height`（省略可、初期値は800と600）：表示する最大の幅と縦横比が決まる |
| `tweet.html` | `url`：投稿のアドレス。投稿以外のXのアドレス（アカウントなど）を指定すると、そのアドレスへのタイルになる |
| `x-follow.html` | `user`：`@`を除いたアカウント名 |

## <a id="common-mistakes"></a>よくある間違い

- ブロックと`{: ... }`の行の間に空行がある（スタイルが適用されません）。
- `{% include %}`の行の前後に空行がない。
- 吹き出しで、コロンの後の半角スペースが抜けている（`: words`ではなく`:words`になっている）。
- `##`の見出しに番号を入力している（「1. 1. Title」のように表示されます）。
- 通常の行を`#`、`-`、`1.`で始めている。この場合は、`\- not a list`のように前にバックスラッシュを付けます。
