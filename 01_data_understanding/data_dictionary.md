# HOMIGO Analytics 360 — Data Dictionary

| Table | Column | Type | Description |
|---|---|---|---|
| `sale_listings` | `listing_id` | `VARCHAR(255)` | One deduplicated source sale observation; not a closed sale. Area denominators separate. |
| `sale_listings` | `source_id` | `VARCHAR(255)` | One deduplicated source sale observation; not a closed sale. Area denominators separate. |
| `sale_listings` | `source_row` | `BIGINT` | One deduplicated source sale observation; not a closed sale. Area denominators separate. |
| `sale_listings` | `city` | `TEXT` | One deduplicated source sale observation; not a closed sale. Area denominators separate. |
| `sale_listings` | `locality` | `TEXT` | One deduplicated source sale observation; not a closed sale. Area denominators separate. |
| `sale_listings` | `locality_key` | `VARCHAR(255)` | One deduplicated source sale observation; not a closed sale. Area denominators separate. |
| `sale_listings` | `title` | `TEXT` | One deduplicated source sale observation; not a closed sale. Area denominators separate. |
| `sale_listings` | `society` | `TEXT` | One deduplicated source sale observation; not a closed sale. Area denominators separate. |
| `sale_listings` | `bhk` | `BIGINT` | One deduplicated source sale observation; not a closed sale. Area denominators separate. |
| `sale_listings` | `bathrooms` | `BIGINT` | One deduplicated source sale observation; not a closed sale. Area denominators separate. |
| `sale_listings` | `balconies` | `BIGINT` | One deduplicated source sale observation; not a closed sale. Area denominators separate. |
| `sale_listings` | `carpet_sqft` | `DECIMAL(20,6)` | One deduplicated source sale observation; not a closed sale. Area denominators separate. |
| `sale_listings` | `super_sqft` | `DECIMAL(20,6)` | One deduplicated source sale observation; not a closed sale. Area denominators separate. |
| `sale_listings` | `asking_price_inr` | `DECIMAL(20,6)` | One deduplicated source sale observation; not a closed sale. Area denominators separate. |
| `sale_listings` | `asking_price_per_carpet_sqft` | `DECIMAL(20,6)` | One deduplicated source sale observation; not a closed sale. Area denominators separate. |
| `sale_listings` | `asking_price_per_super_sqft` | `DECIMAL(20,6)` | One deduplicated source sale observation; not a closed sale. Area denominators separate. |
| `sale_listings` | `source_rate_text` | `TEXT` | One deduplicated source sale observation; not a closed sale. Area denominators separate. |
| `sale_listings` | `furnishing` | `TEXT` | One deduplicated source sale observation; not a closed sale. Area denominators separate. |
| `sale_listings` | `status` | `TEXT` | One deduplicated source sale observation; not a closed sale. Area denominators separate. |
| `sale_listings` | `transaction_type` | `TEXT` | One deduplicated source sale observation; not a closed sale. Area denominators separate. |
| `sale_listings` | `floor_text` | `TEXT` | One deduplicated source sale observation; not a closed sale. Area denominators separate. |
| `sale_listings` | `ownership` | `TEXT` | One deduplicated source sale observation; not a closed sale. Area denominators separate. |
| `sale_listings` | `price_raw` | `TEXT` | One deduplicated source sale observation; not a closed sale. Area denominators separate. |
| `sale_benchmark` | `listing_id` | `VARCHAR(255)` | One sale observation in separately published benchmark. No listing identifiers, do not union with primary sales. |
| `sale_benchmark` | `source_id` | `VARCHAR(255)` | One sale observation in separately published benchmark. No listing identifiers, do not union with primary sales. |
| `sale_benchmark` | `source_row` | `BIGINT` | One sale observation in separately published benchmark. No listing identifiers, do not union with primary sales. |
| `sale_benchmark` | `city` | `TEXT` | One sale observation in separately published benchmark. No listing identifiers, do not union with primary sales. |
| `sale_benchmark` | `locality` | `TEXT` | One sale observation in separately published benchmark. No listing identifiers, do not union with primary sales. |
| `sale_benchmark` | `locality_key` | `VARCHAR(255)` | One sale observation in separately published benchmark. No listing identifiers, do not union with primary sales. |
| `sale_benchmark` | `property_name` | `TEXT` | One sale observation in separately published benchmark. No listing identifiers, do not union with primary sales. |
| `sale_benchmark` | `bhk` | `BIGINT` | One sale observation in separately published benchmark. No listing identifiers, do not union with primary sales. |
| `sale_benchmark` | `bathrooms` | `BIGINT` | One sale observation in separately published benchmark. No listing identifiers, do not union with primary sales. |
| `sale_benchmark` | `area_sqft_unspecified` | `DECIMAL(20,6)` | One sale observation in separately published benchmark. No listing identifiers, do not union with primary sales. |
| `sale_benchmark` | `asking_price_inr` | `DECIMAL(20,6)` | One sale observation in separately published benchmark. No listing identifiers, do not union with primary sales. |
| `sale_benchmark` | `asking_price_per_sqft` | `DECIMAL(20,6)` | One sale observation in separately published benchmark. No listing identifiers, do not union with primary sales. |
| `sale_benchmark` | `rating` | `DECIMAL(20,6)` | One sale observation in separately published benchmark. No listing identifiers, do not union with primary sales. |
| `rental_listings` | `listing_id` | `VARCHAR(255)` | One exact-deduplicated asking rental observation; not a lease or occupancy event. |
| `rental_listings` | `source_id` | `VARCHAR(255)` | One exact-deduplicated asking rental observation; not a lease or occupancy event. |
| `rental_listings` | `source_row` | `BIGINT` | One exact-deduplicated asking rental observation; not a lease or occupancy event. |
| `rental_listings` | `city` | `TEXT` | One exact-deduplicated asking rental observation; not a lease or occupancy event. |
| `rental_listings` | `locality` | `TEXT` | One exact-deduplicated asking rental observation; not a lease or occupancy event. |
| `rental_listings` | `locality_key` | `VARCHAR(255)` | One exact-deduplicated asking rental observation; not a lease or occupancy event. |
| `rental_listings` | `title` | `TEXT` | One exact-deduplicated asking rental observation; not a lease or occupancy event. |
| `rental_listings` | `bhk` | `BIGINT` | One exact-deduplicated asking rental observation; not a lease or occupancy event. |
| `rental_listings` | `bathrooms` | `BIGINT` | One exact-deduplicated asking rental observation; not a lease or occupancy event. |
| `rental_listings` | `balconies` | `BIGINT` | One exact-deduplicated asking rental observation; not a lease or occupancy event. |
| `rental_listings` | `area_sqft_unspecified` | `DECIMAL(20,6)` | One exact-deduplicated asking rental observation; not a lease or occupancy event. |
| `rental_listings` | `monthly_asking_rent_inr` | `DECIMAL(20,6)` | One exact-deduplicated asking rental observation; not a lease or occupancy event. |
| `rental_listings` | `rent_per_sqft` | `DECIMAL(20,6)` | One exact-deduplicated asking rental observation; not a lease or occupancy event. |
| `rental_listings` | `reported_area_rate` | `DECIMAL(20,6)` | One exact-deduplicated asking rental observation; not a lease or occupancy event. |
| `rental_listings` | `furnishing` | `TEXT` | One exact-deduplicated asking rental observation; not a lease or occupancy event. |
| `rental_benchmark` | `listing_id` | `VARCHAR(255)` | Historical rental observations; raw deposit/brokerage/maintenance values not interpreted because encoding/units are uncertain. |
| `rental_benchmark` | `source_id` | `VARCHAR(255)` | Historical rental observations; raw deposit/brokerage/maintenance values not interpreted because encoding/units are uncertain. |
| `rental_benchmark` | `source_row` | `BIGINT` | Historical rental observations; raw deposit/brokerage/maintenance values not interpreted because encoding/units are uncertain. |
| `rental_benchmark` | `source_split` | `TEXT` | Historical rental observations; raw deposit/brokerage/maintenance values not interpreted because encoding/units are uncertain. |
| `rental_benchmark` | `source_split_row` | `BIGINT` | Historical rental observations; raw deposit/brokerage/maintenance values not interpreted because encoding/units are uncertain. |
| `rental_benchmark` | `city` | `TEXT` | Historical rental observations; raw deposit/brokerage/maintenance values not interpreted because encoding/units are uncertain. |
| `rental_benchmark` | `locality` | `TEXT` | Historical rental observations; raw deposit/brokerage/maintenance values not interpreted because encoding/units are uncertain. |
| `rental_benchmark` | `locality_key` | `VARCHAR(255)` | Historical rental observations; raw deposit/brokerage/maintenance values not interpreted because encoding/units are uncertain. |
| `rental_benchmark` | `address` | `TEXT` | Historical rental observations; raw deposit/brokerage/maintenance values not interpreted because encoding/units are uncertain. |
| `rental_benchmark` | `bhk` | `BIGINT` | Historical rental observations; raw deposit/brokerage/maintenance values not interpreted because encoding/units are uncertain. |
| `rental_benchmark` | `bathrooms` | `BIGINT` | Historical rental observations; raw deposit/brokerage/maintenance values not interpreted because encoding/units are uncertain. |
| `rental_benchmark` | `area_sqft_unspecified` | `DECIMAL(20,6)` | Historical rental observations; raw deposit/brokerage/maintenance values not interpreted because encoding/units are uncertain. |
| `rental_benchmark` | `monthly_asking_rent_inr` | `DECIMAL(20,6)` | Historical rental observations; raw deposit/brokerage/maintenance values not interpreted because encoding/units are uncertain. |
| `rental_benchmark` | `rent_per_sqft` | `DECIMAL(20,6)` | Historical rental observations; raw deposit/brokerage/maintenance values not interpreted because encoding/units are uncertain. |
| `rental_benchmark` | `furnishing` | `TEXT` | Historical rental observations; raw deposit/brokerage/maintenance values not interpreted because encoding/units are uncertain. |
| `rental_benchmark` | `floor_number` | `BIGINT` | Historical rental observations; raw deposit/brokerage/maintenance values not interpreted because encoding/units are uncertain. |
| `rental_benchmark` | `parking` | `BIGINT` | Historical rental observations; raw deposit/brokerage/maintenance values not interpreted because encoding/units are uncertain. |
| `rental_benchmark` | `property_age` | `TEXT` | Historical rental observations; raw deposit/brokerage/maintenance values not interpreted because encoding/units are uncertain. |
| `rental_benchmark` | `tenant_preference` | `TEXT` | Historical rental observations; raw deposit/brokerage/maintenance values not interpreted because encoding/units are uncertain. |
| `rental_benchmark` | `deposit_raw` | `DECIMAL(20,6)` | Historical rental observations; raw deposit/brokerage/maintenance values not interpreted because encoding/units are uncertain. |
| `rental_benchmark` | `brokerage_raw` | `DECIMAL(20,6)` | Historical rental observations; raw deposit/brokerage/maintenance values not interpreted because encoding/units are uncertain. |
| `rental_benchmark` | `maintenance_raw` | `DECIMAL(20,6)` | Historical rental observations; raw deposit/brokerage/maintenance values not interpreted because encoding/units are uncertain. |
| `rera_projects` | `rera_id` | `VARCHAR(255)` | One registration identifier, not necessarily one building or currently available unit. |
| `rera_projects` | `source_id` | `VARCHAR(255)` | One registration identifier, not necessarily one building or currently available unit. |
| `rera_projects` | `source_row` | `BIGINT` | One registration identifier, not necessarily one building or currently available unit. |
| `rera_projects` | `project_name` | `TEXT` | One registration identifier, not necessarily one building or currently available unit. |
| `rera_projects` | `promoter_name` | `TEXT` | One registration identifier, not necessarily one building or currently available unit. |
| `rera_projects` | `project_type` | `TEXT` | One registration identifier, not necessarily one building or currently available unit. |
| `rera_projects` | `status` | `TEXT` | One registration identifier, not necessarily one building or currently available unit. |
| `rera_projects` | `district` | `TEXT` | One registration identifier, not necessarily one building or currently available unit. |
| `rera_projects` | `taluka` | `TEXT` | One registration identifier, not necessarily one building or currently available unit. |
| `rera_projects` | `pincode` | `VARCHAR(255)` | One registration identifier, not necessarily one building or currently available unit. |
| `rera_projects` | `registration_date` | `DATE` | One registration identifier, not necessarily one building or currently available unit. |
| `rera_projects` | `original_completion` | `DATE` | One registration identifier, not necessarily one building or currently available unit. |
| `rera_projects` | `proposed_completion` | `DATE` | One registration identifier, not necessarily one building or currently available unit. |
| `rera_projects` | `total_units` | `BIGINT` | One registration identifier, not necessarily one building or currently available unit. |
| `rera_projects` | `as_of` | `DATE` | One registration identifier, not necessarily one building or currently available unit. |
| `postal_places` | `postal_place_id` | `VARCHAR(255)` | One postal-place record; PIN codes are not unique at this grain. |
| `postal_places` | `source_id` | `VARCHAR(255)` | One postal-place record; PIN codes are not unique at this grain. |
| `postal_places` | `source_row` | `BIGINT` | One postal-place record; PIN codes are not unique at this grain. |
| `postal_places` | `country_code` | `TEXT` | One postal-place record; PIN codes are not unique at this grain. |
| `postal_places` | `pincode` | `VARCHAR(255)` | One postal-place record; PIN codes are not unique at this grain. |
| `postal_places` | `place_name` | `TEXT` | One postal-place record; PIN codes are not unique at this grain. |
| `postal_places` | `state` | `TEXT` | One postal-place record; PIN codes are not unique at this grain. |
| `postal_places` | `district` | `TEXT` | One postal-place record; PIN codes are not unique at this grain. |
| `postal_places` | `taluka` | `TEXT` | One postal-place record; PIN codes are not unique at this grain. |
| `postal_places` | `latitude` | `DECIMAL(20,6)` | One postal-place record; PIN codes are not unique at this grain. |
| `postal_places` | `longitude` | `DECIMAL(20,6)` | One postal-place record; PIN codes are not unique at this grain. |
| `postal_places` | `accuracy` | `BIGINT` | One postal-place record; PIN codes are not unique at this grain. |
| `dim_pincode` | `pincode` | `VARCHAR(255)` | Unique PIN bridge derived from source tables; never join postal_places directly to projects. |
| `dim_pincode` | `postal_place_count` | `BIGINT` | Unique PIN bridge derived from source tables; never join postal_places directly to projects. |
| `dim_pincode` | `rera_project_count` | `BIGINT` | Unique PIN bridge derived from source tables; never join postal_places directly to projects. |
| `dim_locality` | `locality_key` | `VARCHAR(255)` | Distinct normalized listing locality labels, not geographic boundaries; no inferred PIN or coordinates. |
| `dim_locality` | `locality_name` | `TEXT` | Distinct normalized listing locality labels, not geographic boundaries; no inferred PIN or coordinates. |
| `dim_locality` | `city` | `TEXT` | Distinct normalized listing locality labels, not geographic boundaries; no inferred PIN or coordinates. |
| `source_manifest` | `source_id` | `VARCHAR(255)` | One dataset provenance record. |
| `source_manifest` | `source_url` | `TEXT` | One dataset provenance record. |
| `source_manifest` | `license` | `TEXT` | One dataset provenance record. |
| `source_manifest` | `source_date` | `TEXT` | One dataset provenance record. |
| `source_manifest` | `scope` | `TEXT` | One dataset provenance record. |
| `source_manifest` | `notes` | `TEXT` | One dataset provenance record. |
| `source_manifest` | `original_files` | `TEXT` | One dataset provenance record. |
| `source_manifest` | `retrieved_on` | `DATE` | One dataset provenance record. |
| `quality_summary` | `dataset` | `TEXT` | Raw to cleaned reconciliation, no real/synthetic mixing. |
| `quality_summary` | `original_rows` | `BIGINT` | Raw to cleaned reconciliation, no real/synthetic mixing. |
| `quality_summary` | `pune_scope_rows` | `BIGINT` | Raw to cleaned reconciliation, no real/synthetic mixing. |
| `quality_summary` | `exact_duplicates_removed` | `BIGINT` | Raw to cleaned reconciliation, no real/synthetic mixing. |
| `quality_summary` | `clean_rows` | `BIGINT` | Raw to cleaned reconciliation, no real/synthetic mixing. |
| `quality_summary` | `notes` | `TEXT` | Raw to cleaned reconciliation, no real/synthetic mixing. |
| `missing_values` | `table_name` | `TEXT` | Field completeness; missing values intentionally retained. |
| `missing_values` | `column_name` | `TEXT` | Field completeness; missing values intentionally retained. |
| `missing_values` | `row_count` | `BIGINT` | Field completeness; missing values intentionally retained. |
| `missing_values` | `missing_count` | `BIGINT` | Field completeness; missing values intentionally retained. |
| `missing_values` | `missing_pct` | `DECIMAL(20,6)` | Field completeness; missing values intentionally retained. |