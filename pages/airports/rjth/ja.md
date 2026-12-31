---
layout: airport
lang: ja
name: "八丈島空港"
icao: RJTH
region: kanto
major: false
cover: /pages/airports/rjth/img/rjth-cover.jpg
date: 2025-03-26
---
この記事には、一部筆者の独自研究及び推測が含まれます。
{: .alert}

## 駐機位置

### SPOT 2/3, 737-800

長さ35m以上の航空機（737-800、A321を含む）は破線上に駐機します。

![](/pages/airports/rjth/img/rjth_parking.jpg)

{% include youtube.html id="Sj9vjpFnx48" start="102" %}

karuchieさんのシーナリーではPBBに不具合があるため、GSJPプロファイルにはこの駐機方向を設定していません。
{: .alert}

## プッシュバック

### 交信

八丈島空港は<mark>リモート空港（RAG空港）</mark>です。
<mark>RAG空港</mark>には管制官、航空管制運航情報官がいませんが
飛行援助センター（FSC）を通じて航空管制運航情報官と連絡を取っています。

情報官はプッシュバック許可を出すことができませんが
パイロットはプッシュバックやタキシング開始を通報しなければなりません。

#### 交信例

ANA9418
: Hachijojima Radio, ANA9418 commence pushback.
{: .pilot}

Hachijojima Radio
: ANA9418, Hachijojima Radio, Roger. RWY26, wind 200 at 6, temperature 25, QNH 2997, commence pushback.
{: .tower}

## グランドハンドリング業者/スポット情報

グラハン業者は、GSXで用意されているオペレーターに基づいて設定されているため
実際にGHを行っている業者とは異なる場合があります。
{: .alert}

{% include_relative tables/operators.md %}

## GSX Pro Profile

{% include_relative gsx-profile.md part="summary" %}

### 要注意点

#### 駐機する際の機体の向きについて

[ERJは、滑走路に平行に駐機し、自走出発することがあります](https://flyteam.jp/photo/4137094)。
前述の通り、737-800(またはA321)はSPOT 2と3の破線上に駐機することもあります。
これらの駐機方向は、当チームが提供するGSXプロファイルではサポートされていません。

{% include_relative gsx-profile.md part="scenery" %}

{% include_relative gsx-profile.md part="download" %}

## Contributors

- ANA7875
- ろくまる
