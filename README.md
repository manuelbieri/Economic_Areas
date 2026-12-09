# Economic Areas

## Topographic Maps

### 1. Purpose
The goal is to generate alternative country borders in Europe based on physical topography, including:
- mountain barriers
- river systems

### 2. Links
- **Mountains and Elevations:** https://ec.europa.eu/eurostat/web/gisco/geodata/digital-elevation-model
- **Rivers (Euro Hydro River Network):** https://land.copernicus.eu/en/products/eu-hydro/eu-hydro-river-network-database


## Population Density, Population Growth, GDP per Capita & Employment

### 1. Definitions and Spatial Units
- **LAU:** municipality/commune-level administrative geography (varies by country) - Local Administrative Units.
- **TL3 (OECD):** “small regions” typically comparable to provinces/counties.
- **NUTS2/NUTS3:** EU statistical regions (NUTS2 ~ basic regions; NUTS3 ~ small regions).


### 2. Scope
- **Granular regions:** LAU (Local Administrative Units) *or* OECD TL3 (small regions).
- **EU regions:** NUTS2 and/or NUTS3.
- **Countries:** EU/EEA.
- **Temporal granularity:** Latest available data in the range of 202-2024

See https://manuelbieri.ch/Economic_Areas for specific maps.


### 3. Links
- Eurostat
  - NUTS/LAU classification: https://ec.europa.eu/eurostat/web/nuts (LAU data includes population and LAU area)
  - NUTS/LAU shapefiles: https://ec.europa.eu/eurostat/web/gisco/geodata/statistical-units/local-administrative-units
  - Regional statistics: https://ec.europa.eu/eurostat/web/regions/database
- OECD
  - Local Data Portal: https://localdataportal.oecd.org
  - Classification is called TL2 or TL3 (Territorial Level) and exists for all OECD countries in one way, shape, or form.


### 4. Indicators

#### 4.1 LAU / TL3

1. **Population Density**  
   - **Definition:** population per unit land area  
   - **Unit:** persons / km^2

2. **Population Growth** (multi-year preferred)  
   - **Definition:** Percentage growth of the population over a time span
   - **Time span:** annual (2021, 2022, 2024 → quality issues with the growth rates in 2023) or 2024-2021

#### 4.2 NUTS2 / NUTS3

1. **GDP per capita**  
   - **Definition:** regional GDP divided by regional population  
   - **Units:** EUR/person

2. **Employment rate**

### OpenStreetMap

Overpass-Queries for https://overpass-turbo.eu/.

#### Highways

```{Overpass QL}
[out:json] [timeout:900];
    {{geocodeArea:Germany}} -> .area_0;
(
    way["highway"="motorway"](area.area_0);
    way["highway"="trunk"](area.area_0);
);
out geom;
```

#### Railways

```{Overpass QL}
[out:json] [timeout:900];
    {{geocodeArea:Germany}} -> .area_0;
(
    way["railway"="rail"](area.area_0);
);
out geom;
```

Build railway index:

- Railway gauge for standard (1435mm) and broad (1524mmm=)
- Maximum speed above and below 125 km/h (half the high speed definition by UCI)

```{Overpass QL}
CASE
  WHEN "gauge" LIKE '%14%' AND "maxspeed" < 125 THEN 0
  WHEN "gauge" LIKE '%15%' AND "maxspeed" < 125 THEN 1
  WHEN "gauge" LIKE '%14%' AND "maxspeed" >= 125 THEN 2
  WHEN "gauge" LIKE '%15%' AND "maxspeed" >= 125 THEN 3
  WHEN "gauge" IS NULL AND "maxspeed" < 125 THEN 4
  WHEN "gauge" IS NULL AND "maxspeed" >= 125 THEN 5
  WHEN "gauge" LIKE '%14%' AND "maxspeed" IS NULL THEN 6
  WHEN "gauge" LIKE '%15%' AND "maxspeed" IS NULL THEN 7
  ELSE 8
END
```