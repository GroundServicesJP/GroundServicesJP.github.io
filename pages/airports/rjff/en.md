---
layout: airport
lang: en
name: "Fukuoka Airport"
icao: RJFF
region: kyushu
major: true
cover: /pages/airports/rjff/img/rjff-cover.jpg
date: 2024-06-07
---
This article contains some of the author’s own research and speculations.
{: .alert}

## Restrictions on the use of APU

Please comply with the following regulation.

> When an aircraft is using an aircraft parking stand with fixed power facilities, APU shall not be used outside the time periods specified below except when specifically acknowledged by the authority as necessary.
> a) Less than 30 minutes prior to the estimated time of departure.
> b) The minimum time required for switching over to the fixed power facilities, after arrival at the parking stand.
> c) For the minimum time required for aircraft maintenance purposes if needed.
> NOTE: Spot 1 - 12 and 53 - 58 are aircraft parking stands with fixed power facilities.
>
> <cite>RJFF AD 2.20.1.6</cite>

## Pushback

### Overview

> 1. Push back from **SPOT 1, 1L and 1R** should be made to **Z** unless otherwise instructed by ATC.
> 2. Push back from **SPOT 2 to 12R** should be made facing to the **south** due to apron and taxiing restrictions.
> 3. An aircraft at the SPOT other than 1, 1L and 1R might be instructed to make push back to Z if necessary.
>    e.g. Push back to Z approved RWY16L/34R.
>    (See RJFF AD2.24 AD CHART)
> 4. Push back from **SPOT 48R, 48L, 49R, 49L, 50R, 50L, 51R, 51L, 52R, 52L, 53, 54, 55, 56, 57 and 58** can be made to **Pushback lane** only for **code letter C and below**.
>    Taxiing after push back shall taxi via the nearest lead-in line to TWY B, with reducing engine power to the extent practicable.
>
> <cite>RJFF AD 2.20.2.2</cite>

### Pushback to Z

There exists a "<mark class="blue">Z Area</mark>" at the north end of A-TWY; the area is used for pushback for SPOT 1-3.

![](/pages/airports/rjff/img/z_area_rjff.png){: width="840"}

The aircraft shall be pushed along Y-TWY (if applicable) and via K-1 taxiway to Z Area, with the aircraft nose facing south at the final position.
To ensure wingspan clearance for other traffic, the aircraft body must be stopped completely within the <mark class="blue">Z Area</mark>, such that the aircraft nose does not stop on the red apron boundary line (ABL).

![](/pages/airports/rjff/img/rjff_to_z.mp4)

### About SPOT 12

Please **avoid heading north pushbacks** for SPOT 12 since Y-TWY merges with A-TWY near SPOT 12. Performing this pushback will block both taxiways.

### About SPOT 48-58 (West Apron)

There exists a **pushback lane (of white dotted line)** west of TWY B.

![](/pages/airports/rjff/img/rjff_pb_lane.png)

The pushback stopping location depends on the size of the aircraft: **aircraft of Code A, B, and C (with a wingspan of 36 meters or less,** or colloquially, **medium (and light) aircraft)** shall stop on the **pushback lane**, while **aircraft with larger wingspans MUST stop on TWY B**.
There is no special ATC phraseology for this operation.

![](/pages/airports/rjff/img/rjff_pb_lane_2.jpg)

Typical aircraft of Code C and below include:

- A320 Family (e.g. A319, A320, A321, A19N, A20N, A21N)
- B737 Family (e.g. B737, B738, B739, B38M, B39M)
- A220 Family (e.g. BCS1, BCS3)
- ERJ Family (e.g. E170, E175, E190)

Although **B757** is a MEDIUM aircraft, it is of **Code D**, with a wingspan of approximately 38m.

### Default Pushback

When the ATC **does not specify the direction/stop location of the pushback**, e.g.

Fukuoka Ground
: ANA9399, Pushback Approved, RWY16L.
{: .tower .left}

**Default pushbacks shall be used.**

| SPOT | Default |
|---|---|
| 1, 1L, 1R | To Z |
| 2 ~ 12R | Heading South |
{: .fixed}

When in doubt, confirm with the ATC.

AKX5661
: Fukuoka Ground, AKX5661, Request pushback. SPOT 11L, Information C.
{: .pilot}

Fukuoka Ground
: AKX5661, Pushback Approved, RWY16L.
{: .tower}

AKX5661
: Confirm heading south, AKX5661.
{: .pilot}

Fukuoka Ground
: AKX5661, Pushback Approved, Heading South, RWY16L.
{: .tower}

### Self Taxi Out

Self taxi-out is available for **propeller aircraft** (ATR/Q400) and **CRJ** at Spots 13-19 and 21.
The aircraft shall make a turn and follow the orange lines to taxi out.

For self taxi-out operations, pilots do not need to request engine startup with the ATC and shall request taxi clearance **after engine startup** in the spot.

### Communication

On initial contact with Fukuoka Ground, please state your

- SPOT Number
- ATIS Information
- EDCT (if provided)

## Ground Handling/Catering Operators

The ground handling operators shown below are based on the GSX operator list; they may not reflect the actual ground handling company.
{: .alert}

Airlines may use a mixture of ground handling companies.
{: .info}

### Domestic

{% include_relative tables/operators-domestic.md %}

\*Do not confuse SAS with Scandinavian Airlines (System). SAS is also the name of a [Japanese ground handling company](https://www.sas-web.jp/en/).

### International

{% include_relative tables/operators-international.md %}

<mark class="red">*</mark>NishiAir provides ground handling services with the JAL logo on the ground service vehicles. However, the ground handlers wear a different uniform from JAL handlers.

NishiAir GSE vehicles in GSX carry NishiAir logos, not JAL logos.
{: .alert}

## Spot Information

Information may be incomplete or not up to date.
{: .alert}

### Domestic

{% include_relative tables/spots-domestic.md %}

### International

Spots for international operations are 47-59.

## GSX Pro Profile

### For SNJSIM's RJFF

{% include_relative gsx-profile.md part="summary" %}

#### Features

- VDGS installed at Spots NR1-12.
- Realistic custom parking STOP location.
- Realistic and various pushback procedures with ATC phraseology.
- Correct ground handling operators at every spot.
- Custom Engine Start Calls/Wing Walkers.

#### Notices to Users

SPOT 50-52 are reconfigured as gate spots. However, this is not reflected in the scenery.
Still, the SPOTs are categorized under "International Terminal" to match the reality.

{% include_relative gsx-profile.md part="scenery" %}

{% include_relative gsx-profile.md part="download" %}

## Contributors

- FUK_Driver
- ろくまる
- ANA7875
- ろぼたん
