# Sales Data Warehouse and OLAP Analytics

An educational Business Intelligence project that transforms operational e-commerce data into a dimensional data warehouse and exposes it through OLAP cubes for multidimensional analysis. The solution combines MySQL, Pentaho Data Integration, Mondrian Schema Workbench, and MDX queries.

## Overview

The source system contains information about users, products, categories, orders, locations, sales, and reviews. Pentaho ETL transformations extract this operational data, derive analytical dimensions and measures, and load it into a separate warehouse.

The warehouse supports two analytical areas:

- **Sales** — revenue and number of sold products by category, time, customer demographics, and seller/customer location
- **Reviews** — count, average, minimum, and maximum ratings by product, category, time, user demographics, and location

## Architecture

```text
Operational MySQL database
          |
          | Pentaho ETL transformations
          v
Dimensional data warehouse
  |-- dimensions: time, category, product, gender, age,
  |               customer location, seller location, user
  `-- fact tables: sales and reviews
          |
          | Mondrian schema
          v
       OLAP cubes
          |
          v
      MDX queries
```

## Features

- Separate operational and analytical MySQL databases
- Automated ETL workflow implemented with Pentaho jobs and transformations
- Dimension extraction and surrogate-key lookup
- Sales and review fact-table loading
- Incremental-load support through the `LASTCHANGE` table
- Two Mondrian OLAP cubes
- Time, category, demographic, product, and geographic dimensions
- Aggregate measures for revenue, sales volume, and product ratings
- Example MDX queries for common analytical scenarios

## Data warehouse model

### Dimensions

- `Vreme` — date, hour, month, and year
- `Kategorija` — product category
- `Artikal` — product and category information
- `Pol` — customer gender
- `Uzrast` — customer year of birth
- `MestoKupca` — customer location
- `MestoProdavca` — seller location
- `Korisnik` — user information used for review analysis

### Fact tables

#### `Prodaja`

Stores sales data with the following measures:

- `Iznos` — total sales amount
- `BrojProdatih` — number of sold items

#### `Recenzija`

Stores product-review data with the measure:

- `Ocena` — product rating

## OLAP cubes

The Mondrian schema in `Schema2.xml` defines:

### `Prodaja` cube

- `BrojProdatih` — sum of sold items
- `IznosProdatih` — sum of sales revenue

### `Recenzija` cube

- `BrojOcena` — number of ratings
- `ProsekOcena` — average rating
- `MaksOcena` — maximum rating
- `MinOcena` — minimum rating

## Project structure

```text
IS2_PROJEKAT/
|-- operativna-struktura.sql       # Operational database schema
|-- operativna-podaci.sql          # Initial operational data
|-- operativna-podaci-dodatno.sql  # Additional data for incremental loading
|-- skladiste-struktura.sql        # Data-warehouse schema
|-- VariableForIds.ktr             # ETL variables and identifier preparation
|-- Dimenzione.ktr                 # Dimension loading
|-- Artikal.ktr                    # Product-dimension loading
|-- ProdajaRecenzija.ktr           # Sales and review fact loading
|-- punjenjeBaze.kjb               # Main Pentaho ETL job
|-- Job 1.kjb                      # Alternative/exported Pentaho job
|-- Schema2.xml                    # Mondrian dimensions, cubes, and measures
|-- upiti-mdx.txt                  # Example analytical MDX queries
|-- 220335.zip                     # Original submission archive
`-- README.md
```

## Requirements

- MySQL Server
- Pentaho Data Integration (Spoon/Kettle)
- Pentaho Schema Workbench or another Mondrian-compatible OLAP environment
- MySQL JDBC driver configured in Pentaho

The ETL files expect MySQL on `localhost:3306` and use the following databases:

- `operativna_baza`
- `skladiste`

## Setup

### 1. Create the operational database

Run the scripts in this order:

```bash
mysql -u root -p < operativna-struktura.sql
mysql -u root -p < operativna-podaci.sql
```

The additional data script can be used later to demonstrate incremental loading:

```bash
mysql -u root -p < operativna-podaci-dodatno.sql
```

### 2. Create the data warehouse

```bash
mysql -u root -p < skladiste-struktura.sql
```

### 3. Configure Pentaho connections

Open the `.ktr` and `.kjb` files in Pentaho Data Integration and verify both database connections:

- `operativna_baza` — source database
- `skladiste` — destination warehouse

The exported Pentaho jobs contain absolute paths from the original development machine. Update every transformation path in the job entries to match the location where you cloned this repository.

### 4. Run the ETL workflow

Open `punjenjeBaze.kjb` in Spoon and execute the job. It coordinates the following transformations:

1. `Dimenzione.ktr`
2. `Artikal.ktr`
3. `VariableForIds.ktr`
4. `ProdajaRecenzija.ktr`

After execution, inspect the dimension and fact tables in the `skladiste` database.

### 5. Configure the OLAP schema

Open `Schema2.xml` in Pentaho Schema Workbench, configure its MySQL connection, validate the schema, and publish it to a Mondrian-compatible server.

## Example analyses

The queries in `upiti-mdx.txt` demonstrate analyses such as:

- sales revenue grouped by product category and year;
- number of products sold by seller location;
- number of reviews by month;
- average rating by product category and seller location; and
- minimum and maximum ratings grouped by user.

## Portfolio highlights

This project demonstrates practical knowledge of:

- ETL pipeline design
- relational and dimensional data modeling
- fact and dimension tables
- incremental data loading
- OLAP cube modeling
- analytical querying with MDX
- integration between Pentaho, Mondrian, and MySQL

## Author

**Mateja Plazinić**  
[GitHub profile](https://github.com/matejaplazinic)
