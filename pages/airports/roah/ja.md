---
layout: airport
lang: ja
name: "那覇空港"
icao: ROAH
region: kyushu
major: true
cover: /pages/airports/roah/img/roah-cover.jpg
date: 2024-08-10
---
この記事には、一部筆者の独自研究及び推測が含まれます。
{: .alert}

## APUの使用制限

那覇空港では、以下の規定を遵守してください。

> 航空機が固定動力設備付きのスポットを使用する場合は、管理者が特に必要と認める場合を除き、次に掲げる時間を超えて補助動力装置を使用してはならない。
> (1) 出発予定時刻前の30分間
> (2) 到着後、固定動力設備が使用可能となるまでの最小限度の時間
> (3) 航空機が点検整備のため補助動力装置を必要とする場合は、それに要する最小限度の時間
> 備考：**スポット21～27**及び**31～37**は、**固定動力設備**が設置されている。
>
> <cite>ROAH AD 2.20.1.4</cite>

## 出発機事項

> 全てのIFR出発機は、エンジン始動**5分前**に那覇デリバリーと通信設定し、次に掲げる事項を通報すること。
> a) 航空機呼出符号
> b) 目的地
> c) 要求高度 （代替要求高度がある場合は、当該高度）
> d) 駐機位置 （スポット番号）
>
> <cite>ROAH AD 2.20.1.2(a).A</cite>

## 駐機位置

### SPOT 11-14について

SPOT12/13では、プロペラ機はオレンジの実線に駐機します。
B737のような小型ジェット機は、オレンジ色の破線(SPOT 12M/13M)上に駐機します。

![](/pages/airports/roah/img/roah_1213.png)

スポット11/14に駐機する全ての航空機は、以下の矢印で示された位置に駐機する必要があります。
スポット11の破線上に駐機してしまうと、出発の際に長距離のプッシュバックが必要になります。

![](/pages/airports/roah/img/roah_1114.png)

なお、A321より大きい航空機は、スポット11～14に駐機することが禁止されています。

### SPOT 21/27/31について

スペースの制約により、B767より大きい航空機は、SPOT 21/27/31に駐機することは禁止されています。

### NR6 Apron (SPOT 61-66)について

B767より大きい航空機については、スポット62～66に駐機することは禁止されており
大型の航空機はSPOT 61/63E、および65Eを使用するものとします。

## プッシュバック

### 自走出発

ATRやQ400といった**プロペラ機**の自走出発は、**11番～16番スポット**にて行う事ができます。
**B737/ERJ/A320**の自走出発は、**11番スポット**にて行う事ができます。
その場合、航空機は転回してオレンジ色の線に沿って地上走行します。

理論的には、SPOT15と16が空いている場合にのみ、SPOT14からの自走出発が可能です。
{: .question}

### 指定場所プッシュバック

那覇空港ではエプロンのスペースが限られているため、多くのプッシュバックにおいて指定された場所まで長距離を移動する必要があります。
プッシュバックの終点として指定される場所は、エプロン上にマークされています。
(場合によっては、エプロン上のマークを終点として使用しないこともあります。)

#### STOP LINEまでプッシュバック

![](/pages/airports/roah/img/stop_line.jpg)

那覇空港には1、2、3、4、A1、D1、D2、O STOP LINEが存在しています。
STOP LINEは<mark>黄色の破線</mark>で示されています。
機首が**STOP LINEの後ろ**に来るまでプッシュバックします。
各スポットからSTOP LINE上へプッシュバックする指示はこのように発出されます。

> *"\[callsign\], Naha GND, pushback approved, on \[taxiway of the STOP LINE\], until \[name\] STOP LINE, \[other instruction/information\]."*

Naha Ground
: JAL914, Naha GND, pushback approved, on A taxiway, until NR1 STOP LINE, RWY36R.
{: .tower .left}

各STOP LINEに対応するスポットは以下の表のとおりです。

※下記が想定されるシナリオです(全てのシナリオが網羅されている訳ではありません)。
{: .alert}

| STOP LINE | 対象スポット |
|---|---|
| 1 STOP | *Heading South:* 24~27、31~33<br>*Heading North (RWY18L):* 34 |
| 2 STOP | *Heading South:* 24<br>*Heading North (RWY18L):* 25~27、31~34 |
| 3 STOP | *Heading South:* 11M、12M、13M、14、21~23<br>*Heading North (RWY18L):* 24 |
| 4 STOP | *Heading North (RWY18L):* 11M、12M、13M、14、21~24 |
| A1 STOP | *Heading North:* 51/51L/51R~52 |
| D1 STOP | *Heading South:* 43~46 |
| D2 STOP | *Heading South:* 36~42 |
| O STOP | *Heading South:* 45~46、51/51R |
{: .center}

#### エンジン始動位置(仮称)までプッシュバック

![](/pages/airports/roah/img/roah_esl.jpg)

シーナリーには新旧のM1マークがあります。現在運用中の新マークは、旧マークの東側のものです。
{: .info}

那覇空港にはP1、P2、K1、K2、M1、M2エンジン始動位置(仮称)が存在しています。
エンジン始動位置(仮称)は、<mark><mark class="blue">白線または黄色の四角マーク</mark></mark>で特徴付けられます。
機首を**マークの上**に押し込みます。
各スポットからこれらのエンジン始動位置(仮称)上へプッシュバックする指示はこのように発出されます。

> *"\[callsign\], Naha GND, pushback approved on \[name\], \[other instruction/information\].*

Naha Ground
: JAL914, Naha GND, pushback approved on K2, RWY36R.
{: .tower .left}

各エンジン始動位置(仮称)に対応するスポットは以下の表のとおりです。

※下記が想定されるシナリオです(全てのシナリオが網羅されている訳ではありません)。
{: .alert}

| エンジン始動位置 | 対象スポット |
|---|---|
| P1 | *Heading South:* 43~46 |
| P2 | *Heading South:* 36~42 |
| K1 | *Heading West:* 24~25、33~34 |
| K2 | *Heading West:* 24~26、32~34、27※、31※ |
| M1 | *Heading West:* 14、23~24 |
| M2 | *Heading West:* 13~14、22~23、12M※、21※ |
{: .center}

※なお、**SPOT12M/21**はM2より、**SPOT27/31**はK2より東側にあり、それぞれのエンジン始動位置(仮称)へ直接プッシュバックできません。そのため、特殊な方法でプッシュバックを行います。しかし、指示に使用される用語はK2/M2のままです。

#### SPOT12M/21/27/31について

B767より大きい航空機はSPOT21/27/31を使用できません。
A321より大きい航空機はSPOT12Mを使用できません。
{: .alert}

**B737/ERJ/A320の場合**は、さらに**東側にある白い横線**までプッシュバックを行います。

![](/pages/airports/roah/img/roah_c1c2.png)

**B767の場合**は、下図のようなpush-and-pull (reverse) pushbackを行います。機体をK2/M2の後方までプッシュした後、K2/M2まで前方に引きます。

![](/pages/airports/roah/img/roah_c1_pb.mp4)

#### Clear E-1/E-2

![](/pages/airports/roah/img/roah_e1e2.jpg)

SPOT 36~41については、E-1およびE-2誘導路を空けるようにプッシュバックを行うことがあります。
機首が**CLEARINGマークの後ろ**に来るまでプッシュバックします。E1/E2 CLEARINGマークは<mark>黄色の破線</mark>で示されています。

Naha Ground
: JAL914, Naha GND, pushback approved on A-taxiway, clear E-2 (taxiway).
{: .tower .left}

#### まとめ

![](/pages/airports/roah/img/roah_terminal_apron.png)

### 通常プッシュバック

那覇空港では、スペースに余裕がある場合、管制官が通常のプッシュバックを指示する場合があります。通常のプッシュバックでは、指定された場所までプッシュする必要はなく、プッシュバック時間を短縮するために、航空機が誘導路に到達した時点で、すぐにプッシュバック終了となります。

Naha Ground
: JAL914, Naha GND, pushback approved on A-taxiway, heading south.
{: .tower .left}

Naha Ground
: JAL914, Naha GND, pushback approved on C-1 taxiway, (heading west).
{: .tower .left}

通常のプッシュバックの中でも、実際の運用に基づく特殊なパターンをいくつか紹介します。

#### SPOT 23/25/33/35について

スポット25または35から機首方位を北にするプッシュバック、およびスポット23または33から機首方位を南にするプッシュバックの場合、航空機は機体をA-TWYに対して垂直に移動させ、その後北または南に曲げます。

![](/pages/airports/roah/img/roah_35_pb.mp4)

### SPOT 51L/52/51/51R について

下図を参照してください。

![](/pages/airports/roah/img/5251lr.png)

### NR6 Apron (SPOT 61-66)について

以下に紹介されているプッシュバックは、正しくない可能性があります。
{: .alert}

SPOT61-66からのプッシュバックについては、下図を参照してください。

![](/pages/airports/roah/img/nr6_apron.png)

プッシュバックには、中型機（B737/A320/ERJ）用のスラントプッシュバック、通常プッシュバック、エンジン始動位置（Z1/Z2）へのプッシュバックの3パターンがあります。

## グランドハンドリング/ケータリング業者

グランドハンドリング(GH)業者は、GSXで用意されているオペレーターに基づいて設定されているため、実際にGHを行っている業者とは異なる場合があります。
{: .alert}

### 国内線

{% include_relative tables/operators-domestic.md %}

### 国際線

{% include_relative tables/operators-international.md %}

## スポット情報

情報が最新でない、もしくは完全でない可能性があります。
{: .alert}

### 国内線

{% include_relative tables/spots-domestic.md %}

空港北側の**貨物エリア (NR6 Apron)** も、一部旅客便が使用する事があります。主に**臨時便/ヤマト運輸**等が使用しています。

※41番スポットは国際線と共用

### 国際線

41番～45番スポットは、国際線で使用されています。
空港北側の**貨物エリア (NR6 Apron)** も、一部国際線が使用する事があります。
※41番スポットは国内線と共用

## GSX Pro Profile

### For MK-Studios's ROAH

GSJPプロファイルをインストールする前に、他のROAHプロファイルを削除してください。
{: .alert}

{% include_relative gsx-profile.md part="summary" %}

#### 特徴

- 機体を判別して駐機位置が変わるように設定されています。
- ATCでの実際の表現に基づいた多様なプッシュバックが設定されています。
- すべてのスポットで、設定可能な正しいグランドハンドリング業者を配置しています。
- すべてのスポットで、正しい翼幅制限が設定されています。
- ボーディングアニメーションが調整されています。
- カスタムエンジン始動通話/翼端監視員が設定されています。
- MROJapan/JTAメンテナンスセンターを含む、全旅客貨物スポットが設定されています。

#### ご注意！

##### SPOT 12/13について

GSJPプロファイルのスポット12/13(実線)は、スポット12M/13M(破線)を基準に設定しています。プロペラ機でこれらの地点にスポットインする場合には、設定された破線でなく実線上への駐機となりますので、マーシャラーの指示に従わず、ご自身で判断してください。

##### SPOT 43R/44Rについて

シミュレータの制限のため、スポット43R/44Rは機能しません。GSXはスポット43R/44Rに駐機していることを認識できず、PBBが接続されません。

##### 機体に応じた駐機位置

シーナリーの制限のため、22番と43-44番スポットには機体に応じた駐機位置を設定していません。

{% include_relative gsx-profile.md part="scenery" %}

#### プロファイル

以下の手順でインストールしてください。

1. 同じ空港の古いプロファイル（自動生成されたプロファイル、ご自身で作成されたプロファイルなど）が既に存在している場合は、バックアップのうえ削除してください。
2. **`.ini`と`.py`ファイル**を `%AppData%\Virtuali\GSX\MSFS` にペーストしてください。

※`.ini`ファイル内のAFCAD.bglの書き込み欄は空欄のままで問題ありません。

{% include linkcard.html url="https://github.com/GroundServicesJP/GroundServicesJP_GSXProfiles" %}

## Contributors

- ゆた
- ろくまる
- ANA7875
- ろぼたん
- FUK_Driver
