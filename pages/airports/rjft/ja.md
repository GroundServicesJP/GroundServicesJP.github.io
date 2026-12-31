---
layout: airport
lang: ja
name: "熊本空港"
icao: RJFT
region: kyushu
major: false
cover: /pages/airports/rjft/img/rjft-cover.jpg
date: 2025-03-09
---
この記事には、一部筆者の独自研究及び推測が含まれます。
{: .alert}

## 駐機位置

### SPOT 1

ATRの駐機方向は重要です。

> <u>Note</u> : as often as possible, park the aircraft with windrelative to the nose at 10 o’clock to minimize noise and exhaust gas interference when in hotel mode.
>
> <cite>ATR F.C.O.M 2.03.20 P1</cite>

日本語訳：
<u>注意</u>：可能な限り、風を機首の10時の方向から受けるように駐機し、Hotel Modeで駐機する際の騒音や排気ガスによる干渉を最小限にすること。

この運用に対応するため、SPOT 1の駐機方向は(少なくとも)3つあります。
駐機位置は、下の図に示されています。

![](/pages/airports/rjft/img/rjft_spot_1_park.jpg)

KeisimさんのRJFTシーナリーにはこのマーキングはありません。
{: .info}

## プッシュバック

### ショートプッシュバック

ショートプッシュバック(**誘導路中心線**から45°だけ傾けて停止させるプッシュバック)は、**中型機 (B737/A320/A321/ERJなど) + 767**でのみ利用可能です。

![](/pages/airports/rjft/img/rjft_short_pb.mp4)

### 短距離直進プッシュバック

短距離直進プッシュバックは、プロペラ機が自走にてタクシーアウトすることを可能としています。
この方式では、航空機を短い距離だけまっすぐに押してプッシュバックを完了したのち、左に転回してタキシングを行います。

このようなプッシュバックを実行する場合、ATCへの要求は**不要です**。
プッシュバックとエンジン始動が完了した後、地上走行を要求します。

このプッシュバックでは、赤いエプロン境界線(ABL)に最も近い"T"マークの位置で停止してください。

![](/pages/airports/rjft/img/rjft_q400_pb.jpg)

シーナリーにこのマークがない場合は、機尾がABL線にかからないよう、ABL線から36m離れた位置で停止するのが一般的な目安です。
{: .info}

例:

{% include youtube.html id="Xst2BCGtnao" %}

### 自走出発

プロペラ機は周辺の障害物との接触リスクを最小限に抑えられれば、自走出発が可能です。
そうでない場合は、短距離直進プッシュバックを使用します。

各スポットの転回方向を以下にまとめています。

| スポット | **転回方向** |
|---|---|
| 1 | 右 |
| その他 | 左 |

管制官にエンジンの始動許可を要求する必要はなく
**エンジン始動後**にスポットで地上走行の許可を要求することになります。

### 交信

熊本グランドへのイニシャルコンタクト時には、下記の項目を伝達します。

- SPOT番号
- ATIS情報

#### 交信例

JAL628
: Kumamoto Ground, JAL628, request pushback, SPOT 4, Information F.
{: .pilot}

Kumamoto Ground
: JAL628, Kumamoto Ground, short pushback approved, RWY07.
{: .tower}

JAL628
: Short pushback approved, RWY07, JAL628.
{: .pilot}

{% include youtube.html id="HxRwCSA2Jxo" start="91" %}

## グラハン業者とスポット情報

グラハン業者は、GSXで用意されているオペレーターに基づいて設定されているため
実際にGHを行っている業者とは異なる場合があります。
{: .alert}

{% include_relative tables/operators.md %}

\*SASとScandinavian Airlines (System)を混同しないでください。SASという[日本のGH会社](https://www.sas-web.jp/)があります。

<mark class="red">※</mark>[NishiAir](https://nnr-airservice.jp/)は、JAL塗装のGSEにてハンドリングサービスを提供していますが、グランドハンドラーはJALハンドラーとは異なる制服を着ています。

## GSX Pro Profile

### For Keisimさん's RJFT

Keisimさんが旧ターミナルのシーナリーもリリースしているので、"[**RJFT Kumamoto Airport \[New Terminal Ver.\] \| 阿蘇くまもと空港, Japan**](https://jp.flightsim.to/file/84141/rjft-kumamoto-airport-new-terminal-ver-japan)"のシーナリーを使用していることを確認してください。
{: .alert}

{% include_relative gsx-profile-keisim.md part="summary" %}

#### 要注意点

##### SPOT 1

シーナリーでは、SPOT 1がPBBスポットとして設定されています。
しかし、リアルでは、これは正しくありません。
ですから、GSJPプロファイルでは、SPOT 1のPBBは無効になっています。

{% include_relative gsx-profile-keisim.md part="scenery" %}

{% include_relative gsx-profile-keisim.md part="download" %}

### For SNJSIM's RJFT

{% include_relative gsx-profile-snjsim.md part="summary" %}

#### 要注意点

##### SPOT 1

プロファイルに指定された駐機の向きは南向きです。

{% include_relative gsx-profile-snjsim.md part="scenery" %}

{% include_relative gsx-profile-snjsim.md part="download" %}

## Contributors

- FUK_Driver
- ANA7875
- ろぼたん
