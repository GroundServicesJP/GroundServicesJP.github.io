---
layout: airport
lang: ja
name: "釧路空港"
icao: RJCK
region: hokkaido
major: false
cover: /pages/airports/rjck/img/rjck-cover.jpg
date: 2024-04-17
---
この記事には、一部筆者の独自研究及び推測が含まれます。
{: .alert}

## プッシュバック

### 概要

下記のマップをご参照ください。

![](https://github.com/GroundServicesJP/GroundServicesJP_PushbackMap/blob/main/RJCK.png?raw=true)

GSJPが提供するGSX Pro Profileでは、2番スポットは自走出発可能スポットとしたため
プッシュバックの設定がされていません。
{: .info}

#### 凡例

![](https://github.com/GroundServicesJP/GroundServicesJP_PushbackMap/raw/main/README_images/1.png){: width="840"}

![](https://github.com/GroundServicesJP/GroundServicesJP_PushbackMap/raw/main/README_images/2.png)

### ショートプッシュバック

釧路空港では、ショートプッシュバック(基準線から45°だけ傾けて停止させるプッシュバック)は、中型機 (B737/A320/A321) でのみ利用可能です。
パイロットは必要に応じて「Short Pushback」を明確に要求することになっています。

前輪が白い点線上に来るように停止させますので、白い点線を停止位置基準線としてご利用ください。

例:

{% include youtube.html id="Ue4vUt_U1rY" %}

### 交信

釧路空港においては、45°だけ傾け機体を停止させるプッシュバックのATC表現は「Short Pushback」となりますので、他の空港にて使用されている「Slant(斜め) Pushback」は使用しないでください。

いかなるプッシュバックに関しても、パイロットはプッシュバックを要求する際には
現在の駐機スポットと現在受領しているATISを報告するものとします。

#### ショートプッシュバック交信例

JAL8102
: Kushiro Tower, JAL8102, request short pushback, spot 6. We have 0100z weather.
{: .pilot}

Kushiro Tower
: JAL8102, Kushiro Tower, short pushback approved RWY35.
{: .tower}

JAL8102
: Short pushback approved RWY35, JAL8102.
{: .pilot}

参考動画もあります。

{% include youtube.html id="i2j_nujMRTs" start="95" %}

{% include youtube.html id="3F2dHXYfa88" start="32" %}

## グランドハンドリング業者/スポット情報

グランドハンドリング業者は、GSXで用意されているオペレーターに基づいて設定されているため、実際にGHを行っている業者とは異なる場合があります。
{: .alert}

{% include_relative tables/operators.md %}

## GSX Pro Profile

{% include_relative gsx-profile.md %}
