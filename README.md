# Infrastructure and Economic Areas in Europe

## Maps

The maps were created with QGIS 3.44.16 using the data sources described below. The source files are available upon reasonable request.

The maps are available on [manuelbieri.ch/Economic_Areas/](https://manuelbieri.ch/Economic_Areas/).

## Data

### Economic Data

The maps use the European definitions of [nomenclature of territorial units for statistics (NUTS) and local administrative units (LAU)](https://ec.europa.eu/eurostat/web/gisco/geodata/statistical-units).

| Indicator | Year | Unit or calculation | Level  | Source |
| --- | --- | --- |---| --- |
| Population density | 2023  | People per km² | LAU  | [Eurostat](https://ec.europa.eu/eurostat/web/gisco/geodata/statistical-units/local-administrative-units)[^euro] |
| GDP per capita | 2022 | GDP / total population | NUTS3  | [Eurostat](https://ec.europa.eu/eurostat/databrowser/product/page/nama_10r_3gdp__custom_19729509)[^euro] |
| Employment rate | 2022 | Employed people / total population | NUTS3  | [Eurostat](https://ec.europa.eu/eurostat/databrowser/product/page/nama_10r_3empers__custom_19763219)[^euro] |
| House prices | 2026 | Price per m² | NUTS3  | [EREI](https://erei.iwh-halle.de/dashboard/)[^erei] |
| Rents | 2026 | Rent per m² | NUTS3  | [EREI](https://erei.iwh-halle.de/dashboard/)[^erei] |

[^euro]: Data was retrieved in January 2026. Due to ongoing updates to the Eurostat database, current values for the same period may differ.

[^erei]: Koetter, M., Noth, F., & Woebbeking, F. (2026). *European Real Estate Index (EREI): A near-real-time European Real Estate Index EREI: Monthly listing prices and rents for residential real estate.* IWH Technical Reports No. 2/2026. Data was retrieved in December 2026 from the [official EREI-API](https://erei.iwh-halle.de/dashboard/).


### Road and Railway Data

Road and railway data was retrieved from [OpenStreetMap](https://www.openstreetmap.org/copyright) via the Overpass API using [Overpass Turbo](https://overpass-turbo.eu/).
Railway data was cross-checked against [OpenRailwayMap](https://www.openrailwaymap.org). Terrain data comes from [Mapzen Global Terrain](https://registry.opendata.aws/terrain-tiles/).

#### Overpass Queries

The following queries retrieve road and railway data (example for Germany).

##### Highways

```{Overpass QL}
[out:json] [timeout:900];
    {{geocodeArea:Germany}} -> .area_0;
(
    way["highway"="motorway"](area.area_0);
    way["highway"="trunk"](area.area_0);
);
out geom;
```

##### Railways

```{Overpass QL}
[out:json] [timeout:900];
    {{geocodeArea:Germany}} -> .area_0;
(
    way["railway"="rail"](area.area_0);
);
out geom;
```
