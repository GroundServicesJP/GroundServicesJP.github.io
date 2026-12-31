---
layout: airport
lang: ja
name: "神戸空港"
icao: RJBE
region: kinki
major: false
cover: /pages/airports/rjbe/img/rjbe-cover.jpg
date: 2024-06-01
---
この記事には、一部筆者の独自研究及び推測が含まれます。
{: .alert}

## APUの使用制限

神戸空港では、以下の規定を遵守してください。

> 航空機が固定電源設備付きのスポットを使用する場合は、管理者が特に認める場合を除き、次に掲げる時間を超えて補助動力装置の使用を控えるよう努めなければならない。
> (1) 出発予定時刻前の30分間
> (2) 到着後、固定電源設備または航空機用電源車が使用可能となるまでに必要とする最小限の時間
> (3) 航空機が点検整備のための補助動力を必要とする場合は最小限の時間
> 注 ： スポット3 ～ 6は固定電源設備が設置されている。
>
> <cite>RJBE AD 2.20.1.2</cite>

## 駐機位置

### SPOT 2/8

ATRの駐機方向は重要です。

> <u>Note</u> : as often as possible, park the aircraft with windrelative to the nose at 10 o’clock to minimize noise and exhaust gas interference when in hotel mode.
>
> <cite>ATR F.C.O.M 2.03.20 P1</cite>

日本語訳：
<u>注意</u>：可能な限り、風を機首の10時の方向から受けるように駐機し、Hotel Modeで駐機する際の騒音や排気ガスによる干渉を最小限にすること。

この運用に対応するため、SPOT 2/8の駐機方向は(少なくとも)2つあります。

{% include tweet.html url="https://twitter.com/nobuya0827/status/1887373129086869952" %}

{% include tweet.html url="https://twitter.com/WING_ACE/status/1888117422994891073" %}

KAZEさんのRJBEシーナリーにはATRの駐機マーキングはありません。
{: .info}

## プッシュバック

### 概要

下のマップをご参照ください。

![](/pages/airports/rjbe/img/rjbe_pb.png)

#### 凡例

<span style="color:#292ac7">青 ... Pushback within Apron</span>
<span style="color:#a036bc">紫 ... Normal Pushback to P-TWY</span>

### 交信

2024.10.8より、神戸グランド(122.075)がグランドコントロールを担当しています。
昔の特殊運用に関する文章には取り消し線を引いています。
参考: [【お知らせ】神戸空港　地上管制の運用変更 (日本航空機操縦士協会)](https://www.japa.or.jp/9730)
{: .alert}

~~クリアランスデリバリーは、神戸グランド(122.075)によって管制されており~~
~~神戸空港の飛行場(タワー)管制と地上(グランド)管制業務は神戸タワー (118.5) の管轄となっています。~~
~~この運用方法は、神戸空港における各種ヘリコプターの運航に役立っています。~~**(古い情報)**
神戸~~タワー~~グランドへのコンタクト時には、下記項目を伝達します。

- SPOT番号
- ATIS情報
- EDCT (EDCTが有効な場合)

~~また、神戸空港でのATC運用についてのより詳しい紹介については、下記リンクを参照してください。~~**(古い情報)**
[~~https://note.com/robotaaaan/n/n368e5029949a~~](https://note.com/robotaaaan/n/n368e5029949a)

#### 交信例

SKY112
: Kobe Ground, SKY112, request pushback, SPOT 5, Information O. EDCT is 0758z.
{: .pilot}

Kobe Ground
: SKY112, Kobe Ground, pushback within apron approved, RWY09, heading east.
{: .tower}

SKY112
: Pushback within apron approved, RWY09, heading east, SKY112.
{: .pilot}

### Pushback Within Apron

「<mark>Pushback Within Apron</mark>」は、エプロン内で機体を停止させるプッシュバックです。
このプッシュバックは下表に示す条件で利用可能です。

この表には、筆者の独自研究が含まれます。
{: .alert}

| **行**: 自機<br>列: 隣機 | Medium | 767 | Other Heavy |
|---|---|---|---|
| Medium | ○ | ○ | × |
| 767 | ○ | ○ | × |
| Other Heavy | × | × | × |
{: .center}

プッシュバックを行う際は、<u>自機の翼端と周囲の物体との間隔に注意してください</u>。

エプロン上の**白い実線**を停止位置の基準線とし、この線に沿うようにプッシュバックを行ってください。

このプッシュバックのATCにおける表現は「Pushback Within Apron」となります。
「Pushback Within Apron」が可能であるにもかかわらず、ATCが「within apron」を指定しない場合はATCに確認を行ってください。
「Pushback Within Apron」を実行できない場合は、ATCに報告してください。

### 自走出発

ATRは周辺の障害物との接触リスクを最小限に抑えられれば、自走出発が可能です。

接触リスクを軽減するため、各スポットの転回方向を以下にまとめています。

| **スポット** | **転回方向** |
|---|---|
| 2 | 右 |
| 8 | 左 |

## グランドハンドリング業者情報

グラハン業者は、GSXで用意されているオペレーターに基づいて設定されているため
実際にGHを行っている業者とは異なる場合があります。
{: .alert}

{% include_relative tables/operators.md %}

\*SASとScandinavian Airlines (System)を混同しないでください。SASという[日本のGH会社](https://www.sas-web.jp/)があります。

## GSX Pro Profile

{% include_relative gsx-profile.md part="summary" %}

### シーナリー

このシーナリーには、国際線SPOT（11~15）は含まれておりませんのでご注意ください。
{: .alert}

{% include linkcard.html url="https://flightsim.to/file/5940/kobe-airport-upgrade" %}

{% include_relative gsx-profile.md part="download" %}

## Contributors

- ANA7875
- ろくまる
- ろぼたん
- TAKAMA
- ゆた
