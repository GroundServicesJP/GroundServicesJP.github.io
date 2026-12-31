---
layout: page
lang: ja
title: "GSJP Airport Handlers"
permalink: /ja/gsx-handlers/
description: "GSX Pro用のGSJP Airport Handlers：導入ガイド、共有ライブラリの説明、既知の不具合。"
wide: true
date: 2026-03-08
---
GSJP Airport Handlersは現在ベータ版の段階にあります。
ご意見やご感想は、ぜひGSJP Discordや[Github Issues](https://github.com/GroundServicesJP/GroundServicesJP_GSXProfiles/issues)でお寄せください。
{: .alert}

**既知の不具合**
上空でSPOTを選択した場合、Handlerの一部の機能が正常に動作しないことが確認されています。
正しく動作させるために、着陸後、一度GSXを再起動していただくようお願いいたします。
{: .alert}

## 導入ガイド

1. すべてのGSJP Airport Handlerには共有ライブラリが必要です。
   [https://github.com/GroundServicesJP/GroundServicesJP_GSXProfiles/tree/main/lib](https://github.com/GroundServicesJP/GroundServicesJP_GSXProfiles/tree/main/lib) からすべてインストールし、**`%APPDATA%\Virtuali\Handlers\lib`** に置いてください。
2. 各空港用Handler（`_handler.py`で終わるファイル）を**`%APPDATA%\Virtuali\GSX\MSFS`** にインストールしてください。
3. Airport Handlerを更新する際は、GitHubから共有ライブラリを再インストールすることを強く推奨します。

---

例として、RJFS（SNJSIM）のプロファイル（`.ini`および`.py`ファイル）とHandlerをインストールする手順を説明します。

1. 共有ライブラリ
   **`%APPDATA%\Virtuali\Handlers\lib`**には、以下のファイルが含まれている必要があります。
   - ~~`gsjp_auto_profie_fetch_v1.py`~~
   - `gsjp_model_disabler_v1.py`
   - `gsjp_mototok_handler_v1.py`
   - `gsjp_operator_correlation_v1.py`
2. プロファイル (.ini/.py)
   **`%APPDATA%\Virtuali\GSX\MSFS`**には、以下のファイルが含まれている必要があります。
   - `rjfs-snjsim.ini`
   - `rjfs-snjsim.py`
   - `rjfs-snjsim_handler.py`

## はじめに

GSX Version 3.8.2以降では、Airport Handlerが導入され、以下の機能が実現可能になります。

- `.py`/`.ini`プロファイルの自動更新（handlerスクリプトは除く）
- よりリアルなGSE車両の挙動
- 航空会社に応じたGHオペレーター(業者)の自動選択
- 日本ではあまり見られない一部GSE車両の無効化
- カスタムVDGS表示
- ......

GroundServicesJP（GSJP）は、全GSJP空港に対応したAirport Handlerの提供を目指しています。

## 共有ライブラリバージョン一覧

| ライブラリ | バージョン | 備考 |
|---|---|---|
| Automatic GSX Profile (`.ini`/`.py`) Fetcher | 1.0 | 廃止 |
| Mototok Behavior Handler | 1.0 |  |
| Auto Operator Selector | 1.0 |  |
| Model Disabler | 1.0 |  |
| Japanese VDGS Display | N/A | 非共有ライブラリ構成。各Handlerスクリプト内に個別のロジックとして実装します。 |
{: .fixed}

## 共有ライブラリの説明

### Automatic GSX Profile (`.ini`/`.py`) Fetcher

#### 対応（予定）空港

~~全GSJP空港~~ 廃止

#### 説明

このライブラリは、プロファイルを自動的に取得します。これにより、ユーザーが手動でプロファイルを更新する必要はなくなります。

#### 仕様

ユーザーが対象の空港シーナリーに入る際、GSJPプロファイルを更新するかどうかの確認メッセージが毎回表示されます。ユーザーがいずれかのオプションを選択することで、処理が進行します。

![](/pages/gsx-handlers/img/auto_update_request.png){: .shadow .center}

---

プロファイルの更新が行われた場合のみ、通知が送信されます。
通知が表示されない場合は、プロファイルが更新されていないことを示しており、以下のいずれかの理由が考えられます。

- 最新のプロファイルが既に適用されている（更新の必要がない）
- 更新に失敗した

![](/pages/gsx-handlers/img/auto_update_success.png){: .shadow .center}

#### 警告

プロファイルを編集したい場合は、**自動更新機能を無効にしてください**。
機能を有効にしたままにすると、GSJPのGitHubから最新のプロファイルが自動的にダウンロードされ、**行った編集内容がすべて上書きされてしまいます。**
機能を無効にする最も安全な方法は、**共有ライブラリまたはAirport Handlerを削除することです。**
{: .alert}

### Mototok Behavior Handler: 使用可否チェック

#### 対応（予定）空港

RJOO, RJFS, RJBB (対応予定)

#### 依存関係

**プロファイル設定にて、Mototokを選択する必要があります。**

![](/pages/gsx-handlers/img/mototok-select.png){: .shadow}

#### 説明

日本の空港において、以下の条件を**一つでも**満たさない場合、Mototok 8600(NG) は使用されません。

1. 95t (210,000 lbs)未満であること。
   (8600NGは105tまでの牽引が可能ですが、システム上の制約および挙動の安定化のため、8600の95tに制限を統一しています。)
2. 以下の指定空港での運用であること。
   - ANA (運航者)： RJOOまたはRJFS
   - JAL (運航者)：RJOO
   - CKTS (GH業者)：RJBB
3. 各オペレーターにおいて、以下の機種が適用されます。
   - ANA (運航者)：A320/A321/737
   - JAL (運航者)：737/ERJ
   - CKTS (GH業者)：ICAO ARC Code C以下

---

航空会社または機種が規定の条件を満たしていない場合でも、HandlerはMototokを使用するかどうかをユーザーに確認します。10秒以内に応答がない場合は、代わりに**トーバー付きのタグ車**が配備されます。

![](/pages/gsx-handlers/img/mototok_options.png){: .shadow .center}

---

Mototok Spacer 200はより重量のある航空機を牽引できますが、日本では使用されていません。
そのため、この共有ライブラリでは、対応空港においてMototok Spacer 200が生成されないように設定されています。

### Mototok Behavior Handler: Mototok早期接続の無効化

#### 対応（予定）空港

RJOO, RJFS, RJBB (対応予定)

#### 説明

Mototokが不必要に早く機体へ接続されるのを防ぎ、よりリアルなプッシュバック手順を再現します。

### Mototok Behavior Handler: GSJP Mototokリペイントの自動選択

#### 対応（予定）空港

RJOO, RJFS, RJBB (対応予定)

#### 依存関係

**GSJP Mototokリペイントが必要です。**
[https://flightsim.to/addon/105589/gsx-pro-japanese-ground-handling-repaint-mototoks](https://flightsim.to/addon/105589/gsx-pro-japanese-ground-handling-repaint-mototoks)

#### 説明

航空会社・GH業者に基づいて対応するMototokリバリーを自動的に選択します。
Mototokの使用可否チェック（RJOO／RJFSで対象外の航空会社を使用した場合など）を回避した場合、この機能は正常に動作しません。

### Auto Operator Selector

#### 対応（予定）空港

全GSJP空港

#### 説明

この共有ライブラリは、運用中の航空会社に基づいて、最適なオペレーター（GHおよびケータリング）を自動的にマッチングします。
これにより、ユーザーが手動でオペレーターを選択する必要はありません。

#### 仕様

GH車両の生成前（降機、搭乗、またはPBB操作などのオペレーションを選択した際）に、オペレーターを自動選択するかどうかの確認メッセージが表示されます。30秒以内に応答がない場合は、オペレーターが自動的に決定されます。

![](/pages/gsx-handlers/img/auto_opr_msg.png){: .center}

---

万が一、Handlerが自動的にオペレーターを特定できなかった場合は、通常のGSXオペレーター選択メニューが表示されます。
航空会社とオペレーターの関係テーブルは、GitHub上で更新されており、自動選択が行われるたびにHandlerによって最新情報が読み込まれます。

#### 注意

GSXが使用中の航空会社を判別できない場合、オペレーターの自動選択が正常に行われません。

### Model Disabler

#### 対応（予定）空港

全GSJP空港
&lt;対応空港で実際に運用されているGSE車両に基づいて決定されます。>

#### 説明

この共有ライブラリにより、CCL35Sローダー/Neoplanバスの生成の無効化が可能になります。

### Japanese VDGS Display: 汎用表示

#### 対応（予定）空港

RJTT, RJAA (対応予定), RJCC (対応予定), RJGG (対応予定), RJOO, RJFF (対応予定)

#### 説明

TSAT運用が行われていない空港、またはTSATデータが取得できない場合は、実際の運用に合わせて、VDGSには汎用の空白画面が表示されます。

![](/pages/gsx-handlers/img/generic_japanese_vdgs.png){: .shadow}

### Japanese VDGS Display: TSAT

#### 対応（予定）空港

RJTT, RJAA (対応予定)

#### はじめに

![](/pages/gsx-handlers/img/tsat_japanese_vdgs.png){: .shadow}

TSAT表示機能は、オンラインのデータソース（現在はVATSIM FPLまたはSimbrief）を基に、AIPに記載されているとおりのTSAT表示を行います。

#### TSATデータソース

![](/pages/gsx-handlers/img/tsat_source_select.png){: .shadow .center}

GH車両の生成前（降機、搭乗、またはPBB操作などのオペレーションを選択した際）に、TSATデータソースの選択画面が表示されます。

##### VATSIM FPL

![](/pages/gsx-handlers/img/vatsim_cid.png){: .shadow .center}

VATSIMのデータを利用するには、VATSIM CIDを入力する必要があります。
入力されたCIDをキーとしてVATSIMデータフィードを検索し、一致する飛行計画データを抽出します。

---

![](/pages/gsx-handlers/img/tsat_source_vatsim_fpl.png){: .shadow .center}

VATSIM FPLデータの取得に成功した場合、通知メッセージが表示されます。

---

![](/pages/gsx-handlers/img/tsat_source_vatsim_fpl_fail.png){: .center}

VATSIM FPLデータが取得できない場合は、代替としてSimbriefのデータが使用されます。
（なお、VATSIMデータの取得はバックグラウンドで継続して試みられ、データが確認され次第、通知メッセージが表示されます。）

##### Simbrief

![](/pages/gsx-handlers/img/tsat_source_simbrief.png){: .center}

#### TSAT表示ルール

- TSATの20分前からVDGS表示により通知されます。
  - 1行目に “TSAT” と表示されます。
  - 2行目にTSAT時刻が表示されます。
  - 3行目にTSAT時刻までのカウントダウン（分）が表示されます。(Figure 1)
- カウントダウンが0分を過ぎた場合には、30分間DLA表示となります。(Figure 2)
- TSATに変更がある場合には、3分間CHG表示となります。(Figure 3)
- TSATが失効する場合には、VDGS表示により通知されます。(Figure 4)

![](/pages/gsx-handlers/img/tsat_display_aip.png){: .shadow .center}
*RJTT AD 2.20.2.1*

##### カウントダウン（3行目）の表示内容

- 分表示：初期TSATおよびCHG表示3分経過後のTSATで、カウントダウンが-20～0分の場合
- DLA表示：初期TSATおよびCHG表示3分経過後のTSATで、カウントダウンが1～30分の場合
- CHG表示：ソースの変更またはTSAT更新によるTSAT変更が対象。表示は3分間保持。CHG中に新しいTSATが出た場合、CHGの3分カウントダウンはリセットされます。

#### 汎用表示への切り替え条件

- TSATの20分以上前、または30分以上経過したデータが取得された場合。
- 現在時刻がTSATの運用時間外 (羽田: 2120z ~ 1359z、成田: 2100z ~ 1130z) である場合。
- 取得されたTSATデータが正しくない（無効な）場合。
- すべてのデータソースからの取得に失敗した場合。

#### エラーモード

- VDGSに「RJTT GATE」と表示されている場合、handlerが正常に動作していません。`Couatl.log`を確認してください。
