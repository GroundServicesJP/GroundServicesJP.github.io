---
layout: airport
lang: ja
name: "中標津空港"
icao: RJCN
region: hokkaido
major: false
cover: /pages/airports/rjcn/img/rjcn-cover.jpg
date: 2024-05-05
---
この記事には、一部筆者の独自研究及び推測が含まれます。
{: .alert}

## プッシュバック

### 自走出発

全スポットから<mark>自走出発</mark>が可能です。
SPOT1から自走出発をする場合、左へ転回して自走出発します。
ただし、タクシーアウト時に翼と建物のクリアランスを保つため「T」マークから約30メートル離れた場所に駐機されていることが前提となります。

また、SPOT 1ではプッシュバックを使用することもできます。

### 交信

中標津空港は<mark>リモート空港（RAG空港）</mark>です。
<mark>RAG空港</mark>には管制官、航空管制運航情報官がいませんが
飛行援助センター（FSC）を通じて航空管制運航情報官と連絡を取っています。

情報官はプッシュバック許可を出すことができませんが
パイロットはプッシュバックやタキシング開始を通報しなければなりません。

#### 交信例

ANA9418
: Nakashibetsu Radio, ANA9418 commence pushback.
{: .pilot}

Nakashibetsu Radio
: ANA9418, Nakashibetsu Radio, Roger. RWY26, wind 200 at 6, temperature 25, QNH 2997, commence pushback.
{: .tower}

## グランドハンドリング/給油業者

黒い文字の業者名は、GSXで用意されているオペレーターの名称です。
{: .alert}

{% operators %}

## スポット情報

情報は最新でない、もしくは完全でない可能性があります。
{: .alert}

{% include_relative tables/spots.md %}

## GSX Pro Profile

{% include_relative gsx-profile.md part="summary" %}

### 要注意点

#### 駐機する際の機体の向きについて

SPOT 2またはSPOT3に駐機する航空機は、滑走路に平行する形で駐機する設定にされています。
通常の運航では航空機は東を向いて駐機するためにそう設定されていますが、
[ATRについては航空機の設計により風上に機首を向けて駐機する場合があります。](https://x.com/amx_official/status/1781468710160720371)
このタイプの駐機方法(風向きによって駐機位置を変える)は、当チームが提供するGSXプロファイルではサポートされていません。

{% include_relative gsx-profile.md part="scenery" %}

{% include_relative gsx-profile.md part="download" %}
