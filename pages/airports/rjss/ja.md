---
layout: airport
lang: ja
name: "仙台空港"
icao: RJSS
region: tohoku
major: false
cover: /pages/airports/rjss/img/rjss-cover.jpg
date: 2024-09-16
---
この記事には、一部筆者の独自研究及び推測が含まれます。
{: .alert}

[Takamaさん](https://x.com/B77W_JPN)の多大なるご協力のもと、当記事およびプロファイル作成が行われました。
{: .info}

## 駐機位置

### SPOT 6

CRJ/プロペラ機は、スポット6のオレンジの実線の西側にある**<mark>オレンジの破線</mark>**に駐機する必要があります。

![](/pages/airports/rjss/img/rjss_spot6_stop.jpg)

KAZEさんのシーナリーにはオレンジの破線は存在していません。
{: .alert}

### SPOT 11-14

CRJ/プロペラ機は、下の画像のように白い破線上に駐機してください。

![](/pages/airports/rjss/img/spot1114parkspot.png)

KAZEさんのシーナリーでは、白の破線が黄色の破線になっています。ご注意ください。
{: .alert}

![](/pages/airports/rjss/img/rjss_spot1114_dashedline.png){: width="900"}

大型機は、SPOT13またはSPOT Aを使用するものとします。

## プッシュバック

### 交信

仙台グラウンドへのコンタクト時には、下記の項目を伝達します。

- SPOT番号
- EDCT (EDCTが有効な場合)

### エプロン内でのプッシュバック

「<mark>Pushback Within Apron</mark>」は、エプロン内で機体を停止させるプッシュバックです。
**中型機(737/320/321/ERJ/...)と767**に適用されます。
停止位置の基準線として、エプロン上の**<mark class="full">黄色の破線</mark>**と平行するようにプッシュバックを行ってください。

KAZEさんのシーナリーでは、白の破線が黄色と黒の実線になっています。ご注意ください。
{: .alert}

![](/pages/airports/rjss/img/rjss_pblane.png){: width="900"}

プッシュバックを行う際は、<u>自機の翼端と周囲の物体との間隔に注意してください</u>。

このプッシュバックのATCにおける表現は「Pushback Within Apron」となります。
「Pushback Within Apron」が可能であるにもかかわらず、ATCが「within apron」を指定しない場合はATCに確認を行ってください。
「Pushback Within Apron」を実行できない場合は、ATCに報告してください。

以下の動画をご参照ください。

{% include youtube.html id="kY7eyIqVnvE" %}

#### 交信例

ANA9260
: Sendai Ground, ANA9260, request pushback, SPOT 5.
{: .pilot}

Sendai Ground
: ANA9260, Sendai Ground, pushback approved, within apron. RWY27, heading west.
{: .tower}

ANA9260
: Pushback approved, within apron, RWY27 heading west, ANA9260.
{: .pilot}

現実の交信例：

{% include youtube.html id="mmy8-LRiBo0" start="1064" %}

### C-TWY上へのプッシュバック

航空機がエプロン内でプッシュバックを行えるようなサイズでない場合、もしくは周囲のトラフィックの状況により、C-TWY上へのプッシュバックが実行されます。

この種のプッシュバックを行う場合の管制官からの指示表現は"<mark>Pushback Approved on C-TWY.</mark>"です。
仙台空港では、通常の"pushback approved"といった指示はありません。
管制官からの指示でプッシュバックの種類が明示されていない場合は、管制官に確認してください。

以下の動画をご参照ください。

{% include youtube.html id="DmUrVJ_zj5o" %}

### Long Pushback

状況により、プッシュバックの指示にlong pushbackが追加される場合があります。
プッシュバックは、航空機のノーズギアが隣のスポットの導入線を越えるまで実施します。

以下の動画をご覧ください。

{% include youtube.html id="HSmKnPHAEtQ" %}

#### 交信例

ANA9260
: Sendai Ground, ANA9260, request pushback, SPOT 5.
{: .pilot}

Sendai Ground
: ANA9260, Sendai Ground, pushback approved, within apron. RWY27. **Make long pushback.**
{: .tower}

ANA9260
: Pushback approved, within apron, RWY27, make long pushback, ANA9260.
{: .pilot}

### 自走出発

ATRやQ400等のプロペラ機およびCRJは、下表に示したスポットにおいて、自走出発が可能です。
機体と駐機スポット周辺の障害物との接触リスクを最小限に抑えるため、障害物のある方向へは転回しません。

| **スポット** | **対象機種** | **転回方向** |
|---|---|---|
| 1 | Prop+CRJ | 左 |
| 4～6、8～10 | Prop+CRJ | 右 |
| 11～14 | Prop+CRJ | 左 (**白い破線**に従う) |
{: .center}

KAZEさんのシーナリーでは、白の破線が黄色の破線になっています。ご注意ください。
{: .alert}

![](/pages/airports/rjss/img/rjss_spot1114_dashedline.png){: width="900"}

以下の動画をご覧ください。

{% include youtube.html id="g7rkVlD9Lm4" %}

また、上記スポットにおいては、管制官にエンジンの始動許可を要求する必要はなく
**エンジン始動後**にスポットでタキシングの許可を要求することになります。

### まとめ

下のマップをご参照ください。

![](/pages/airports/rjss/img/rjss_pushback_position.png)

#### 凡例

<span style="color:#292ac7">青 ... Pushback within Apron</span>
<span style="color:#a036bc">紫 ... Pushback on C-TWY</span>
<span style="color:#00a3af">水色 ... Direct Self Taxi Out (Prop/CRJ ONLY)</span>

## グラハン業者、機内食業者、スポット情報

グラハン業者は、GSXで用意されているオペレーターに基づいて設定されているため
実際にGHを行っている業者とは異なる場合があります。
{: .alert}

{% include_relative tables/operators.md %}

\*SASとScandinavian Airlines (System)を混同しないでください。SASという[日本のGH会社](https://www.sas-web.jp/)があります。

GH業者が[混在している場合](https://www.sankei.com/article/20240514-6UR7IMUWYNNI3DW73HJWXFHKTI/)があります。

---

国内線はSPOT4~14に駐機します。
国際線はSPOT2~4に駐機します。

## GSX Pro Profile

{% include_relative gsx-profile.md part="summary" %}

### ご注意！

SPOT 1、11〜14では、機種に応じて、破線または実線の上に駐機します。

![](/pages/airports/rjss/img/rjss_dashed_spot14.jpg)

![](/pages/airports/rjss/img/rjss_solid_spot14.jpg)

{% include_relative gsx-profile.md part="scenery" %}

{% include_relative gsx-profile.md part="download" %}

## 番外編：令和6年台風第10号

2024年8月、台風10号 "サンサン"からの退避のため、天草エアライン(AMX)とオリエンタルブリッジ(ORC)のATR42(JA01AM、JA10RC)が仙台へ飛来しました。
これらの航空機は、CACエプロンの西側、[JAMCO](https://www.jamco.co.jp/en/index.html)の格納庫前に駐機されました。

![](/pages/airports/rjss/img/rjss_amx_jac.jpg)

グランドハンドリングはJAMCOが担当し、一部専門的なグランドハンドリングを日通航空が担当しました。

その際の航空機の駐機位置については、以下の略図を参照してください。

![](/pages/airports/rjss/img/typhoon1.png)

![](/pages/airports/rjss/img/typhoon23.png)

![](/pages/airports/rjss/img/typhoon4.png)
