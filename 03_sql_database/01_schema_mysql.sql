-- HOMIGO Analytics 360: MySQL 8.0 Normalized Relational Schema
CREATE DATABASE IF NOT EXISTS homigo_pune_analytics
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE homigo_pune_analytics;

CREATE TABLE source_manifest (
    source_id VARCHAR(32) PRIMARY KEY,
    source_url TEXT,
    license VARCHAR(64),
    source_date VARCHAR(64),
    scope VARCHAR(255),
    notes TEXT,
    original_files VARCHAR(255),
    retrieved_on DATE
);

CREATE TABLE dim_locality (
    locality_key VARCHAR(128) PRIMARY KEY,
    locality_name VARCHAR(255) NOT NULL,
    city VARCHAR(64) NOT NULL DEFAULT 'Pune'
);

CREATE TABLE dim_pincode (
    pincode VARCHAR(12) PRIMARY KEY,
    postal_place_count INT NOT NULL DEFAULT 0,
    rera_project_count INT NOT NULL DEFAULT 0
);

CREATE TABLE sale_listings (
    listing_id VARCHAR(20) PRIMARY KEY,
    source_id VARCHAR(32) NOT NULL,
    source_row INT NOT NULL,
    city VARCHAR(64),
    locality VARCHAR(255),
    locality_key VARCHAR(128),
    title TEXT,
    society VARCHAR(255),
    bhk INT,
    bathrooms INT,
    balconies INT,
    carpet_sqft DECIMAL(12,2),
    super_sqft DECIMAL(12,2),
    asking_price_inr DECIMAL(15,2),
    asking_price_per_carpet_sqft DECIMAL(12,2),
    asking_price_per_super_sqft DECIMAL(12,2),
    furnishing VARCHAR(32),
    status VARCHAR(64),
    transaction_type VARCHAR(64),
    ownership VARCHAR(64),
    price_raw VARCHAR(64),
    INDEX idx_sl_loc (locality_key),
    INDEX idx_sl_bhk (bhk),
    CONSTRAINT fk_sl_source FOREIGN KEY (source_id) REFERENCES source_manifest(source_id),
    CONSTRAINT fk_sl_loc FOREIGN KEY (locality_key) REFERENCES dim_locality(locality_key)
);

CREATE TABLE sale_benchmark (
    listing_id VARCHAR(20) PRIMARY KEY,
    source_id VARCHAR(32) NOT NULL,
    source_row INT NOT NULL,
    city VARCHAR(64),
    locality VARCHAR(255),
    locality_key VARCHAR(128),
    property_name VARCHAR(255),
    bhk INT,
    bathrooms INT,
    area_sqft_unspecified DECIMAL(12,2),
    asking_price_inr DECIMAL(15,2),
    asking_price_per_sqft DECIMAL(12,2),
    rating DECIMAL(4,2),
    INDEX idx_sb_loc (locality_key),
    CONSTRAINT fk_sb_source FOREIGN KEY (source_id) REFERENCES source_manifest(source_id),
    CONSTRAINT fk_sb_loc FOREIGN KEY (locality_key) REFERENCES dim_locality(locality_key)
);

CREATE TABLE rental_listings (
    listing_id VARCHAR(20) PRIMARY KEY,
    source_id VARCHAR(32) NOT NULL,
    source_row INT NOT NULL,
    city VARCHAR(64),
    locality VARCHAR(255),
    locality_key VARCHAR(128),
    title TEXT,
    bhk INT,
    bathrooms INT,
    balconies INT,
    area_sqft_unspecified DECIMAL(12,2),
    monthly_asking_rent_inr DECIMAL(12,2),
    rent_per_sqft DECIMAL(10,2),
    reported_area_rate DECIMAL(10,2),
    furnishing VARCHAR(32),
    INDEX idx_rl_loc (locality_key),
    INDEX idx_rl_bhk_furn (bhk, furnishing),
    CONSTRAINT fk_rl_source FOREIGN KEY (source_id) REFERENCES source_manifest(source_id),
    CONSTRAINT fk_rl_loc FOREIGN KEY (locality_key) REFERENCES dim_locality(locality_key)
);

CREATE TABLE rental_benchmark (
    listing_id VARCHAR(20) PRIMARY KEY,
    source_id VARCHAR(32) NOT NULL,
    source_row INT NOT NULL,
    source_split VARCHAR(16),
    city VARCHAR(64),
    locality VARCHAR(255),
    locality_key VARCHAR(128),
    address TEXT,
    bhk INT,
    bathrooms INT,
    area_sqft_unspecified DECIMAL(12,2),
    monthly_asking_rent_inr DECIMAL(12,2),
    rent_per_sqft DECIMAL(10,2),
    furnishing VARCHAR(32),
    floor_number INT,
    parking INT,
    property_age VARCHAR(64),
    tenant_preference VARCHAR(64),
    deposit_raw DECIMAL(15,2),
    INDEX idx_rb_loc (locality_key),
    INDEX idx_rb_bhk (bhk),
    CONSTRAINT fk_rb_source FOREIGN KEY (source_id) REFERENCES source_manifest(source_id),
    CONSTRAINT fk_rb_loc FOREIGN KEY (locality_key) REFERENCES dim_locality(locality_key)
);

CREATE TABLE rera_projects (
    rera_id VARCHAR(32) PRIMARY KEY,
    source_id VARCHAR(32) NOT NULL,
    source_row INT NOT NULL,
    project_name VARCHAR(255),
    promoter_name VARCHAR(255),
    project_type VARCHAR(64),
    status VARCHAR(32),
    district VARCHAR(64),
    taluka VARCHAR(128),
    pincode VARCHAR(12),
    registration_date DATE,
    original_completion DATE,
    proposed_completion DATE,
    total_units INT,
    as_of DATE,
    INDEX idx_rera_pin (pincode),
    INDEX idx_rera_taluka (taluka),
    INDEX idx_rera_status (status),
    INDEX idx_rera_regdate (registration_date),
    CONSTRAINT fk_rera_source FOREIGN KEY (source_id) REFERENCES source_manifest(source_id),
    CONSTRAINT fk_rera_pin FOREIGN KEY (pincode) REFERENCES dim_pincode(pincode)
);

CREATE TABLE postal_places (
    postal_place_id VARCHAR(20) PRIMARY KEY,
    source_id VARCHAR(32) NOT NULL,
    source_row INT NOT NULL,
    country_code VARCHAR(8),
    pincode VARCHAR(12),
    place_name VARCHAR(255),
    state VARCHAR(64),
    district VARCHAR(64),
    taluka VARCHAR(128),
    latitude DECIMAL(9,6),
    longitude DECIMAL(9,6),
    accuracy INT,
    INDEX idx_geo_pin (pincode),
    CONSTRAINT fk_geo_source FOREIGN KEY (source_id) REFERENCES source_manifest(source_id),
    CONSTRAINT fk_geo_pin FOREIGN KEY (pincode) REFERENCES dim_pincode(pincode)
);
