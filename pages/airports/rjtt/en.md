---
layout: airport
lang: en
name: "Tokyo (Haneda) Intl Airport"
icao: RJTT
region: kanto
major: true
cover: /pages/airports/rjtt/img/rjtt-cover-revised.jpg
date: 2024-04-16
---
This article contains some of the author’s own research and speculations.
{: .alert}

## Stand Stop Location

### SPOTs 47-49

**737s** shall park on the **dashed line**.
All other aircraft shall park on the **solid line**.

![](/pages/airports/rjtt/img/rjtt_spot4749_dashed_park.png){: .shadow}

SPOT 49 (previously SPOT 408) has not been updated in karuchie-san's scenery, and there is no dashed line for it.
{: .alert}

### SPOT 82, SPOT 509

**Aircraft with ICAO ARC Code C and below (e.g. B737, or colloquially MEDIUM aircraft)** must **be parked on the dashed line** to ensure adequate wingtip clearance when performing **power out procedure**.

![](/pages/airports/rjtt/img/rjtt_spot82509_dashed_park.png){: .shadow}

## Pushback

For now, please refer to the post on squawk.id (Japanese) as it has provided a comprehensive introduction.
Here, we go through the pushback/departure patterns that are not mentioned on squawk.id.

{% include linkcard.html url="https://squawk.id/vatsim-commentary/for-all-members/airport/rjtt/pushback/" %}

### Slant Pushback

#### Introduction

Haneda Airport has adopted slant (short) pushback at select SPOTs.
This pushback approach is adopted to reduce CO2 emissions and improve punctuality through reduced ground taxi time.

![](/pages/airports/rjtt/img/rjtt_slantpb_diagram.png){: .shadow width="372"}

**Only aircraft with ICAO Airport Reference Code C and below (e.g. A320/1, B737, ERJ, or colloquially, MEDIUM aircraft)** are allowed to perform such pushback.

#### For SPOTs 401R, 501-506, 47-51 (East Cargo Area)

![](/pages/airports/rjtt/img/rjtt_slantpb_east_cargo.png){: .shadow}
*Source chart: RJTT AD2.24-APDC-1 (EFF:20 FEB 2025)*

Slant pushback procedures are adopted at **SPOTs 47-51**, **501-506**.

#### For SPOTs 31-41 (West Cargo Area)

The JAL group has implemented a slant pushback procedure at **SPOTs 32-34 and 36-40**.

The pushback is only available with JAL ground handling and for **ICAO Code C aircraft (e.g. 737, ERJ, or MEDIUM aircraft) only**.

![](/pages/airports/rjtt/img/rjtt_slantpb_west_cargo_revised_2.png){: .shadow}
*Source chart: RJTT AD2.24-APDC-1 (EFF:20 FEB 2025)*

Slant pushback is currently not available for SPOTs 31-36 due to construction. The stop locations of SPOTs 34-36 are being moved taxiway-ward, and SPOTs 31-33 are closed.<br>
Due to space constraints, SPOTs 34-36 will have **pushback to the taxiway** instead of pushback to the pushback-lane, as the standard pushback procedure.
{: .alert}

Reference: [https://press.jal.co.jp/ja/items/uploads/469a349573b24e02d242bf31ae5d6b0880180bdd.pdf](https://press.jal.co.jp/ja/items/uploads/469a349573b24e02d242bf31ae5d6b0880180bdd.pdf)

---

Although SJO Cargo (Yamato Transport) is handled by JAL ground handling and uses A321, the ATC will instruct pushback to W-TWY.

![](/pages/airports/rjtt/img/rjtt_west_cargo_hdgns_on_w.png){: .shadow}
*Source chart: RJTT AD2.24-APDC-1 (EFF:20 FEB 2025)*

Tokyo Ground
: SJO1008, Pushback approved, RWY05. Face north on W.
{: .tower}

#### ATC Phraseology

The ATC phraseology for slant pushback is still "pushback."
ICAO ARC Code C and below aircraft shall perform slant pushback by default, if the ATC does not provide extra pushback instructions.

---

The ATC may specify "short pushback" to provide more clarity in the instructions.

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

### Power Out

Power out departure is available for **ICAO ARC Code C and below aircraft** (like 737/321) from **SPOTs 81-82, 84, 507-509**.
(Aircraft in SPOT 82 and 509 must be **parked on the dashed lines** to use power out.)

![](/pages/airports/rjtt/img/rjtt_power_out_8x_50x.png){: .shadow}
*Source chart: RJTT AD2.24-APDC-1 (EFF:20 FEB 2025)*

---

Pilots **do not need to request engine startup** with the ATC and shall **request taxi clearance after engine startup in the SPOT**.
The beacon light should be on BEFORE starting up the engines.

![](/pages/airports/rjtt/img/rjtt_power_out_1.jpg){: .shadow}

---

Pilots shall taxi along the **<mark>yellow dashed lines</mark>** to the taxiway after engine startup and **after receiving taxi instructions**.

![](/pages/airports/rjtt/img/rjtt_power_out_2.jpg){: .shadow}

## Ground Handling/Catering Operators

### Domestic Passenger

{% include_relative tables/operators-domestic-passenger.md %}

### International Passenger

Information may be incomplete or not up to date.
Airlines may use a mixture of ground handling companies.
The ramp handling operators shown below are based on the GSX operator list; they may not reflect the actual ramp handling company.
{: .alert}

{% include_relative tables/operators-international-passenger.md %}

### Domestic Cargo

{% include_relative tables/operators-domestic-cargo.md %}

## SPOT Information

### Domestic Passenger

All domestic airlines may also use spots in the same terminal other than those listed for them below.
Spots 401(R)-402 and VN/VS are for all domestic airlines and VIP traffic.
{: .info}

Information may be incomplete or not up to date.
{: .alert}

{% include_relative tables/spots-domestic-passenger.md %}

### International Passenger

{% include_relative tables/spots-international-passenger.md %}

### Domestic Cargo

{% include_relative tables/spots-domestic-cargo.md %}

## GSX Profile

### For karuchieさん's RJTT

{% include_relative gsx-profile.md part="summary" %}

#### Features

- VDGS installed at every gate (except a few in Terminal 1 due to technical issues).
- Realistic custom parking STOP location, such that VDGS is viewable at every gate.
- Realistic and various pushback procedures with ATC phraseology.
- Correct ground handling operators at every spot.
- Ground handling equipment placement.
- Custom Engine Start Calls/Wing Walkers.

#### Notices to Users

##### Closure of Spots

The following spots are closed due to the construction of new terminal extensions for terminals [1](https://www.tokyo-airport-bldg.co.jp/files/news_release/000013035.pdf) and [2](https://www.pa.ktr.mlit.go.jp/haneda/haneda/01-gaiyou/saihen/saihen.pdf).

- SPOT 23-24
- SPOTs 31-33
- SPOT 402

These spots will not have any ground services in the GSJP profile.

Please note that **SPOTs 53 and 401** do not reflect the current condition, as their lead-in lines have been adjusted.
GSJP does not recommend usage of these SPOTs.
{: .alert}

![](/pages/airports/rjtt/img/rjtt_scenery_diff_53.png){: width="800"}

{% include_relative gsx-profile.md part="scenery" %}

{% include_relative gsx-profile.md part="download" %}
