---
layout: airport
lang: en
name: "Kumamoto Airport"
icao: RJFT
region: kyushu
major: false
cover: /pages/airports/rjft/img/rjft-cover.jpg
date: 2025-03-09
---
This article contains some of the author’s own research and speculations.
{: .alert}

## Parking Stop Location

### SPOT 1

The orientation of parking is critical for ATR operations.

> <u>Note</u> : as often as possible, park the aircraft with windrelative to the nose at 10 o’clock to minimize noise and exhaust gas interference when in hotel mode.
>
> <cite>ATR F.C.O.M 2.03.20 P1</cite>

To support this operation, there are (at least) three orientations of this SPOT.
Their stop locations are shown in the figure below.

![](/pages/airports/rjft/img/rjft_spot_1_park.jpg)

Please note that this ground marking does not exist in Keisimさん's RJFT scenery.
{: .info}

## Pushback

### Short Pushback

Short pushback (slant pushback, 45 degrees from the **taxiway center line**) is available at Kumamoto Airport. It is only available for **medium aircraft (like B737/A320/A321/ERJ) + 767**.

![](/pages/airports/rjft/img/rjft_short_pb.mp4)

### Short Straight Pushback

Short Straight pushbacks allow props to self-taxi out.
The scheme involves straightforwardly pushing the aircraft a short distance, and the aircraft shall make a counter-clockwise turn to taxi out.

Pilots **do not need to request “pushback”** with the ATC and shall request taxi after pushback and engine startup are completed.

The pushback stop location should be the nearest "T" marking to the red Apron Boundary Line (ABL).

![](/pages/airports/rjft/img/rjft_q400_pb.jpg)

If the scenery does not have such marking, consider stopping 36 meters away from the ABL line, such that the aircraft tail is clear of the ABL line.
{: .info}

Example:

{% include youtube.html id="Xst2BCGtnao" %}

### Self Taxi Out

Propeller aircraft are allowed to make a self taxi-out if the wingtip clearance is secured.
If not, use a short straight pushback to gain space.

The directions of turning for each SPOT are tabulated below.

| Spot | **Turning Direction** |
|---|---|
| 1 | Clockwise (if required) |
| Others | Counter-clockwise |

For self taxi-out operations, pilots do not need to request engine startup with the ATC and shall request taxi clearance **after engine startup** in the spot.

### Communication

On initial contact with Kumamoto Ground, please state the following.

- SPOT Number
- ATIS Information

#### Example Communication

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

## Ground Handling and Spot Information

The ramp handling operators shown below are based on the GSX operator list; they may not reflect the actual ramp handling company.
{: .alert}

{% include_relative tables/operators.md %}

\*Do not confuse SAS with Scandinavian Airlines (System). SAS is also the name of a [Japanese ground handling company](https://www.sas-web.jp/en/).

<mark class="red">※</mark>[NishiAir](https://nnr-airservice.jp/en/) provides ground handling services with the JAL logo on the ground service vehicles. However, the ground handlers wear a different uniform from JAL handlers.

## GSX Pro Profile

### For Keisimさん's RJFT

Please make sure you are using "[**RJFT Kumamoto Airport \[New Terminal Ver.\] \| 阿蘇くまもと空港, Japan**](https://flightsim.to/file/84141/rjft-kumamoto-airport-new-terminal-ver-japan)" scenery as Keisimさん has released a scenery with the old terminal as well.
{: .alert}

{% include_relative gsx-profile-keisim.md part="summary" %}

#### Notices to Users

##### SPOT 1

The scenery has SPOT 1 set up as a SPOT with jetways. However, this is not the case in the real world.
Therefore, the GSJP profile disables the jetway at SPOT 1.

{% include_relative gsx-profile-keisim.md part="scenery" %}

{% include_relative gsx-profile-keisim.md part="download" %}

### For SNJSIM's RJFT

{% include_relative gsx-profile-snjsim.md part="summary" %}

#### Notices to Users

##### SPOT 1

The profile-specified parking orientation is facing south.

{% include_relative gsx-profile-snjsim.md part="scenery" %}

{% include_relative gsx-profile-snjsim.md part="download" %}

## Contributors

- FUK_Driver
- ANA7875
- ろぼたん
