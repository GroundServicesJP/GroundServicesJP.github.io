---
layout: page
lang: en
title: "GSJP Airport Handlers"
permalink: /en/gsx-handlers/
description: "GSJP Airport Handlers for GSX Pro: installation instructions, shared library descriptions and known issues."
wide: true
date: 2026-03-08
---
GSJP Airport Handlers are currently in the beta stage.
Please provide opinions and thoughts on the GSJP Discord/[Github Issues](https://github.com/GroundServicesJP/GroundServicesJP_GSXProfiles/issues).
{: .alert}

**Known Issue**
If you preselect a stand while in the air, some functionalities of the handler will not work.
Please restart GSX after you have landed to allow proper handler functionality.
{: .alert}

## Installation Instructions

1. All GSJP Airport Handlers require shared libraries. Please install everything under
   [https://github.com/GroundServicesJP/GroundServicesJP_GSXProfiles/tree/main/lib](https://github.com/GroundServicesJP/GroundServicesJP_GSXProfiles/tree/main/lib)
   at **`%APPDATA%\Virtuali\Handlers\lib`**.
2. Then, install the respective airport handler (file ending with `_handler.py`) at **`%APPDATA%\Virtuali\GSX\MSFS`**.
3. If updating an airport handler, reinstalling shared libraries from GitHub is recommended.

---

For example, to install RJFS (SNJSIM) Profile (`.ini`/`.py`) and Handler:

1. Installation of Shared Library
   **`%APPDATA%\Virtuali\Handlers\lib`** must contain the following files:
   - ~~`gsjp_auto_profie_fetch_v1.py`~~
   - `gsjp_model_disabler_v1.py`
   - `gsjp_mototok_handler_v1.py`
   - `gsjp_operator_correlation_v1.py`
2. Installation of Profile (`.ini`/`.py`)
   **`%APPDATA%\Virtuali\GSX\MSFS`** must contain the following files:
   - `rjfs-snjsim.ini`
   - `rjfs-snjsim.py`
   - `rjfs-snjsim_handler.py`

## Introduction

Starting with GSX Version 3.8.2, with the introduction of Airport handlers, we can implement the following features:

- Auto-updating `.py`/`.ini` profiles (handler scripts cannot be updated automatically)
- More realistic ground vehicle behaviors
- Operator auto-selection based on current airline
- Disablement of ground vehicles not seen in Japan
- Customized VDGS Display
- ......

GroundServicesJP (GSJP) is working to provide an airport handler for all GSJP airports.

## Shared Library Versions

| Library | Version | Notes |
|---|---|---|
| Automatic GSX Profile (`.ini`/`.py`) Fetcher | 1.0 | Discontinued |
| Mototok Behavior Handler | 1.0 |  |
| Auto Operator Selector | 1.0 |  |
| Model Disabler | 1.0 |  |
| Japanese VDGS Display | N/A | Not a shared library, implemented in individual scripts. |
{: .fixed}

## Shared Library Description

### Automatic GSX Profile (`.ini`/`.py`) Fetcher

#### (Planned) Supported Airports

~~All GSJP Airports~~ Discontinued

#### Description

This shared library handles automatic profile fetching, such that the user will not need to update the profiles manually.

#### Behaviors

The user will be asked every time whether they need to update a GSJP profile when they enter the airport scenery. The user must make a selection.

![](/pages/gsx-handlers/img/auto_update_request.png){: .shadow .center}

---

Notifications are only sent when a profile update has occurred. If no notification is displayed, it indicates that the profile has not been updated, which could be due to one of the following:

- There is no newer version available (the latest profile is already applied).
- The update failed.

![](/pages/gsx-handlers/img/auto_update_success.png){: .shadow .center}

#### Warning

If you wish to customize the profile on your own, you **must disable the auto-update function**. Otherwise, the auto-update system will download the latest profile from the GSJP GitHub and **overwrite your local changes**.
The safest way to disable this feature is to **simply remove the shared library or the airport handler**.
{: .alert}

### Mototok Behavior Handler: Usability Check

#### (Planned) Supported Airports

RJOO, RJFS, RJBB (Planned)

#### Dependency

**The user must select "Mototok" in the airport profile.**

![](/pages/gsx-handlers/img/mototok-select.png){: .shadow}

#### Description

If **any** of the following conditions **cannot be met**, Mototok 8600(NG) should not be used at Japanese airports:

1. If current aircraft total weight is below 95 tons or 210 klbs.
   (8600NG can tow 105 tons, but due to technical difficulty, the limit is unified to the 95 tons of the 8600.)
2. The use of the Mototok is strictly limited to the following operator-airport pairs.
   - For ANA (Airline Operator), the operation must be at RJOO or RJFS.
   - For JAL (Airline Operator), the operation must be at RJOO.
   - For CKTS (Ground Handling), the operation must be at RJBB.
3. The allowed aircraft type varies by operator:
   - ANA (Airline): A320, A321, 737
   - JAL (Airline): 737, ERJ
   - CKTS (Ground Handling): ICAO Aerodrome Reference Code (ARC) of C or lower.

---

The handler will ask if the user would still like to use Mototok, even if the user may not satisfy conditions 2 and 3 (overweight aircraft is not allowed to use Mototok 8600). If the user does not respond in 10 seconds, a towbar tug will be spawned.

![](/pages/gsx-handlers/img/mototok_options.png){: .shadow .center}

---

Although Mototok Spacer 200s can tow heavier aircraft, they do not exist in Japan.
Therefore, with this shared library, Mototok Spacer 200 will never be spawned at supported airports.

### Mototok Behavior Handler: Disable Early Connect

#### (Planned) Supported Airports

RJOO, RJFS, RJBB (Planned)

#### Description

This shared library prevents the tug from connecting to the aircraft during boarding, ensuring a more realistic pushback sequence and avoiding a clash with the GPU.

### Mototok Behavior Handler: Auto-Livery

#### (Planned) Supported Airports

RJOO, RJFS, RJBB (Planned)

#### Dependency

**GSJP Mototok Repaint is required.**
[https://flightsim.to/addon/105589/gsx-pro-japanese-ground-handling-repaint-mototoks](https://flightsim.to/addon/105589/gsx-pro-japanese-ground-handling-repaint-mototoks)

#### Description

This shared library selects the corresponding Mototok livery based on the current airline or ground operator.
If the user bypassed the Mototok usability check (e.g. using a non-applicable airline at RJOO/RJFS), this functionality will fail.

### Auto Operator Selector

#### (Planned) Supported Airports

All GSJP Airports

#### Description

This shared library handles automatic operator (currently ground handling and catering) matching based on the current airline. The user will not need to update an operator manually.

#### Behaviors

Before every vehicle generation (when the user selects Deboarding/Boarding/Jetway/... operations), the user will be asked whether they would like to auto-select the operators. If no response is provided within 30 seconds, the operator will be automatically assigned.

![](/pages/gsx-handlers/img/auto_opr_msg.png){: .center}

---

If the handler cannot find the operators automatically, the user will be able to use the standard GSX operation selection flow.
The airline/operator correlation table is updated dynamically on GitHub and pulled by the handler in every auto-select session.

#### Caution

If GSX cannot deduce the airline you are flying, auto-operator selection will fail to correlate the correct operator.

### Model Disabler

#### (Planned) Supported Airports

All GSJP Airports
&lt;Used depending on the GSE vehicles available to the airport in real life.>

#### Description

The shared library provides disablement of CCL35S and Neoplan bus spawning.

### Japanese VDGS Display: Generic Display

#### (Planned) Supported Airports

RJTT, RJAA (Planned), RJCC (Planned), RJGG (Planned), RJOO, RJFF (Planned)

#### Description

When TSAT is not in operation or data is unavailable, the VDGS will remain blank, adhering to real-world operations in Japan.

![](/pages/gsx-handlers/img/generic_japanese_vdgs.png){: .shadow}

### Japanese VDGS Display: TSAT

#### (Planned) Supported Airports

RJTT, RJAA (Planned)

#### Introduction

![](/pages/gsx-handlers/img/tsat_japanese_vdgs.png){: .shadow}

The TSAT display capability is derived from live online data sources (currently VATSIM FPL or SimBrief) and generates a TSAT readout that strictly adheres to the specifications outlined in Japan AIP.

#### Data Sources

![](/pages/gsx-handlers/img/tsat_source_select.png){: .shadow .center}

Before every vehicle generation (when the user selects Deboarding/Boarding/Jetway/... operations), the user will be asked for their preferred TSAT data source.

##### VATSIM FPL

![](/pages/gsx-handlers/img/vatsim_cid.png){: .shadow .center}

The user will need to input their VATSIM CID to request VATSIM-based data.
The CID will then be used to query VATSIM traffic data to search for a flight plan.

---

![](/pages/gsx-handlers/img/tsat_source_vatsim_fpl.png){: .shadow .center}

If VATSIM FPL Data is successfully fetched, a message will appear.

---

![](/pages/gsx-handlers/img/tsat_source_vatsim_fpl_fail.png){: .center}

If VATSIM FPL Data cannot be fetched, Simbrief data will be used instead.
(VATSIM FPL Data will be continually fetched, and a message will appear if the VATSIM data source appears.)

##### Simbrief

![](/pages/gsx-handlers/img/tsat_source_simbrief.png){: .center}

#### Display Rules

- TSAT is displayed on VDGS 20 minutes prior to TSAT.
  - First Row: Four Character 'TSAT'
  - Second Row: TSAT Time
  - Third Row: Countdown to TSAT in minutes (Figure 1)
- After a countdown of 0, it is displayed as 'DLA' for 30 minutes. (Figure 2)
- When TSAT is changed, the third row becomes 'CHG' for 3 minutes and starts the countdown. (Figure 3)
- When TSAT is voided, this is indicated on the VDGS. (Figure 4)

![](/pages/gsx-handlers/img/tsat_display_aip.png){: .shadow .center}
*RJTT AD 2.20.2.1*

##### Countdown Display Logic

- Minute display: For the initial TSAT, or when CHG has been displayed for more than 3 minutes and countdown within -20 to 0 minutes.
- DLA Display: For the initial TSAT, or when CHG has been displayed for more than 3 minutes, and countdown within 1 to 30 minutes.
- CHG Display: Displayed when source is changed, or TSAT is updated. The display is maintained for 3 minutes. If already in CHG display and a new TSAT appeared, the 3-minute countdown will reset.

#### Conditions to Revert to Generic Display

- When the countdown exceeds 20 minutes before or 30 minutes after the TSAT.
- When the current time is outside of TSAT operation time.
- When the fetched TSAT data is invalid or incorrect.
- When all data source requests fail.

#### Error Modes

- If the VDGS displays "RJTT GATE", it means that the handler is not functioning. Please check `Couatl.log`.
