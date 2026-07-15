# GNSS Satellite Ground-Track Simulator

MATLAB tools that compute and plot the **ground tracks of GPS satellites** from real
almanac data, propagating each satellite's orbit with Keplerian elements and
projecting its position onto a world map. Includes the full chain of coordinate and
time transformations used in satellite navigation.

> Course project for *Navegació Aèria, Cartografia i Cosmologia* (Air Navigation,
> Cartography & Cosmology, Aerospace Systems Engineering, 6th semester).

## What it does

- **Almanac ingestion** — reads a GPS almanac file and derives the current GPS time
  (week, seconds of week, leap seconds, week rollovers) from system time.
- **Orbit propagation** — `Kepler2ECEF` propagates a satellite from its orbital
  elements (semi-major axis, eccentricity, inclination, RAAN, argument of perigee,
  mean anomaly) to an ECEF position, accounting for Earth's rotation rate.
- **Coordinate transforms** — ECEF ↔ geodetic latitude/longitude/altitude
  (`ECEF2LLA`), and Julian Date ↔ UTC conversions (`JDfromUTC`, `UTCfromJD`).
- **Single-satellite ground track** (`GPS.m`) — 24 h ground track of one GPS
  satellite over a world map.
- **Full constellation** (`Satellites.m`) — ground tracks of all 31 GPS satellites,
  colour-coded and labelled by PRN.
- **LEO example** (`LEO.m`) — ground track for a low-Earth-orbit satellite from TLE
  data.

## Tech stack

MATLAB · GPS almanac / TLE data · orbital mechanics · geodesy

## Project structure

```
src/
  almanac.m       GPS time computation + almanac loading
  Kepler2ECEF.m   Orbital-element -> ECEF propagation
  ECEF2LLA.m      ECEF -> geodetic coordinates
  JDfromUTC.m     UTC -> Julian Date
  UTCfromJD.m     Julian Date -> UTC
  time2toa.m      Time-of-almanac handling
  GPS.m           Single GPS satellite ground track
  Satellites.m    Full 31-satellite GPS constellation
  LEO.m           LEO satellite from TLE
  plotworld.m     World-map background
data/
  almanac_week_*.txt   GPS almanac
  Group_11.tle         TLE set
  world_110m.txt       Coastline data for the map
```

## Running it

Open the `src` folder in MATLAB and run:

```matlab
GPS         % one GPS satellite, 24 h ground track
Satellites  % full GPS constellation
```

## Author

Hugo Habas — Aerospace Systems & Telecommunications Engineering.
