---
layout: airport
lang: ja
name: "東京国際空港(羽田)"
icao: RJTT
region: kanto
major: true
cover: /pages/airports/rjtt/img/rjtt-cover-revised.jpg
date: 2024-04-16
---
この記事には、一部筆者の独自研究及び推測が含まれます。
{: .alert}

## 駐機位置

### SPOTs 47-49

**737**は**破線**上に駐機します。
その他の航空機は**実線**上に駐機します。

![](/pages/airports/rjtt/img/rjtt_spot4749_dashed_park.png){: .shadow}

SPOT 49（旧SPOT 408）はkaruchieさんのシーナリーで更新されておらず、
破線は存在しません。
{: .alert}

### SPOT 82、SPOT 509

**ICAO ARC Code C以下の航空機(B737やA321などのMEDIUM機)**は、
**自走出発**を行う際に翼端のクリアランスを確保するため、**破線上に駐機する**必要があります。

![](/pages/airports/rjtt/img/rjtt_spot82509_dashed_park.png){: .shadow}

## プッシュバック

現時点では、squawk.idの包括的な紹介を参照してください(下記URL)。
現在、当サイトにて掲載予定の独自の説明を作成中のため
squawk.idで言及されていないプッシュバックパターンに限って掲載してあります。

{% include linkcard.html url="https://squawk.id/vatsim-commentary/for-all-members/airport/rjtt/pushback/" %}

### スラントプッシュバック

#### 紹介

羽田空港では、特定のSPOTに航空機を一定角度に傾けるスラントプッシュバックを導入しています。
このプッシュバック方式は、地上タキシング時間を短縮することで、CO2排出量の削減と定時運航の向上を両立させることを目的としています。

![](/pages/airports/rjtt/img/rjtt_slantpb_diagram.png){: .shadow width="372"}

**ICAO ARC Code C以下（A320/321、B737、ERJなどの通称MEDIUM機）の航空機のみ**が、このプッシュバックを実施できます。

#### SPOT 401R, 501-506, 47-51 (東貨物地区)

![](/pages/airports/rjtt/img/rjtt_slantpb_east_cargo.png){: .shadow}
*原図: RJTT AD2.24-APDC-1 (EFF:20 FEB 2025)*

**SPOTs 47～51および501～506**でスラントプッシュバック方式を導入しています。

#### SPOT 31-41 (西貨物地区)

日本航空グループは、**SPOTs 32～34および36～40**でスラントプッシュバックも導入しています。

このプッシュバックは、JALのグランドハンドリングでのみ行われており、**ICAO Code C以下の航空機（B737、ERJなどのMEDIUM機）のみ**が対象となります。

![](/pages/airports/rjtt/img/rjtt_slantpb_west_cargo_revised_2.png){: .shadow}
*原図: RJTT AD2.24-APDC-1 (EFF:20 FEB 2025)*

現在、31～36番スポットは工事のためスラントプッシュバックが利用できません。
34～36番スポットは誘導路側に移動し、31～33番スポットは閉鎖されています。<br>
スペースの制約があるため、34～36番スポットでのプッシュバックでは、プッシュバックレーン (pushback-lane) へのプッシュバックではなく、誘導路へのプッシュバックが行われます。
{: .alert}

参考: [https://press.jal.co.jp/ja/items/uploads/469a349573b24e02d242bf31ae5d6b0880180bdd.pdf](https://press.jal.co.jp/ja/items/uploads/469a349573b24e02d242bf31ae5d6b0880180bdd.pdf)

---

SJO（ヤマト運輸）はJALのグランドハンドリングのみで取り扱われていますが、ATCはW-TWYへのプッシュバックを指示します。

![](/pages/airports/rjtt/img/rjtt_west_cargo_hdgns_on_w.png){: .shadow}
*原図: RJTT AD2.24-APDC-1 (EFF:20 FEB 2025)*

Tokyo Ground
: SJO1008, Pushback approved, RWY05. Face north on W.
{: .tower}

#### ATCにおける表現

スラントプッシュバックのATCにおける表現は「Pushback」です。
ICAO ARC Code C以下の航空機は、ATCから特別なプッシュバック指示がない場合、スラントプッシュバックを実施するものとします。

---

より明確にするため、ATCは「**Short Pushback**」を指示する場合があります。

ANA2026
: Tokyo Ground, ANA2026, Request pushback. SPOT 47, with B.
{: .pilot}

Tokyo Ground
: ANA2026, Pushback approved, RWY05. Face south, clear E-12.
{: .tower}

ANA2026
: Pushback approved, RWY05. Face south, clear E-12. ANA2026.
{: .pilot}

Tokyo Ground
: ANA2026, Revised. Pushback approved, RWY05. Make **short pushback**.
{: .tower}

### 自走出発

**ICAO ARC Code C以下の航空機(B737やA321などのMEDIUM機)**の場合、プッシュバックを行わずに自走で出発することが、**SPOT 81～82**、**84**、**507～509**で可能です。
(SPOT 82と509の航空機が自走出発を行うには、**破線に駐機している**必要があります。)

![](/pages/airports/rjtt/img/rjtt_power_out_8x_50x.png){: .shadow}
*原図: RJTT AD2.24-APDC-1 (EFF:20 FEB 2025)*

---

パイロットは、ATCに**エンジン始動許可を要求する必要はなく**、エンジン始動後にスポットでタクシー許可を要求することになります。
エンジン始動前に、衝突防止灯（ビーコンライト）を点灯します。

![](/pages/airports/rjtt/img/rjtt_power_out_1.jpg){: .shadow}

---

エンジン始動後および**走行指示取得後**、**<mark>黄色の破線</mark>**に沿って誘導路まで走行します。

![](/pages/airports/rjtt/img/rjtt_power_out_2.jpg){: .shadow}

## グラハン/ケータリング業者

### 国内旅客線

{% include_relative tables/operators-domestic-passenger.md %}

### 国際旅客線

情報は最新でない、もしくは完全でない可能性があります。
航空会社によっては、グランドハンドリング(以下GH)業者が混在している場合があります。
GH業者は、GSXで用意されているオペレーターに基づいて設定されているため
実際にGHを行っている業者とは異なる場合があります。
{: .alert}

{% include_relative tables/operators-international-passenger.md %}

### 国内貨物便

{% include_relative tables/operators-domestic-cargo.md %}

## スポット情報

### 国内旅客線

日本の国内線を運航する全ての航空会社が、
同じターミナル内の他のスポットも利用できるようにしてあります。
401(R)-402番, VN/VSスポットは国内すべての航空会社やVIPで利用可能にしてあります。
{: .info}

情報は最新でない、もしくは完全でない可能性があります。
{: .alert}

{% include_relative tables/spots-domestic-passenger.md %}

### 国際旅客線

{% include_relative tables/spots-international-passenger.md %}

### 国内貨物便

{% include_relative tables/spots-domestic-cargo.md %}

## GSX Profile

### For karuchieさん's RJTT

{% include_relative gsx-profile.md part="summary" %}

#### 特徴

- すべてのゲートにVDGSが設置されています(技術的な問題により第1ターミナルの一部を除く)
- 機体を判別して駐機位置が変わるように設定され、すべてのゲートでVDGSが正常に動作します
- ATCでの実際の表現に基づいた多様なプッシュバックタイプが設定されています
- すべてのスポットで設定可能な正しいグランドハンドリング業者を配置しています
- グランドハンドリング車両等が配置されています
- カスタムエンジン始動通話/翼端監視員が設定されています

#### 要注意点

##### 閉鎖中のスポット

第[1](https://www.tokyo-airport-bldg.co.jp/files/news_release/000013035.pdf)、第[2](https://www.pa.ktr.mlit.go.jp/haneda/haneda/01-gaiyou/saihen/saihen.pdf)ターミナルの拡張工事に伴い、下記スポットが閉鎖となります。

- SPOT 23-24
- SPOTs 31-33
- SPOT 402

上記スポットには、GSJPプロファイルの地上サービスの設定は行われていません。

**SPOT 53および401**は導入線が調整されたため、
karuchieさんのシーナリーは現在の状態を反映しておりません。
これらのSPOTの使用を推奨しておりません。
{: .alert}

![](/pages/airports/rjtt/img/rjtt_scenery_diff_53.png){: width="800"}

{% include_relative gsx-profile.md part="scenery" %}

{% include_relative gsx-profile.md part="download" %}
