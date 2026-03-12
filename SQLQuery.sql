/* ============================================================
   DATABASE & SCHEMA
============================================================ */
CREATE DATABASE OMOP_CDM_54;
GO
USE OMOP_CDM_54;
GO

IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'dbo')
    EXEC('CREATE SCHEMA dbo');
GO

/* ============================================================
   TABLES
============================================================ */

CREATE TABLE dbo.PERSON (
    person_id INT NOT NULL,
    gender_concept_id INT NOT NULL,
    year_of_birth INT NOT NULL,
    month_of_birth INT NULL,
    day_of_birth INT NULL,
    birth_datetime DATETIME NULL,
    race_concept_id INT NOT NULL,
    ethnicity_concept_id INT NOT NULL,
    location_id INT NULL,
    provider_id INT NULL,
    care_site_id INT NULL,
    person_source_value VARCHAR(50) NULL,
    gender_source_value VARCHAR(50) NULL,
    gender_source_concept_id INT NULL,
    race_source_value VARCHAR(50) NULL,
    race_source_concept_id INT NULL,
    ethnicity_source_value VARCHAR(50) NULL,
    ethnicity_source_concept_id INT NULL
);

CREATE TABLE dbo.OBSERVATION_PERIOD (
    observation_period_id INT NOT NULL,
    person_id INT NOT NULL,
    observation_period_start_date DATE NOT NULL,
    observation_period_end_date DATE NOT NULL,
    period_type_concept_id INT NOT NULL
);

CREATE TABLE dbo.VISIT_OCCURRENCE (
    visit_occurrence_id INT NOT NULL,
    person_id INT NOT NULL,
    visit_concept_id INT NOT NULL,
    visit_start_date DATE NOT NULL,
    visit_start_datetime DATETIME NULL,
    visit_end_date DATE NOT NULL,
    visit_end_datetime DATETIME NULL,
    visit_type_concept_id INT NOT NULL,
    provider_id INT NULL,
    care_site_id INT NULL,
    visit_source_value VARCHAR(50) NULL,
    visit_source_concept_id INT NULL,
    admitted_from_concept_id INT NULL,
    admitted_from_source_value VARCHAR(50) NULL,
    discharged_to_concept_id INT NULL,
    discharged_to_source_value VARCHAR(50) NULL,
    preceding_visit_occurrence_id INT NULL
);

CREATE TABLE dbo.VISIT_DETAIL (
    visit_detail_id INT NOT NULL,
    person_id INT NOT NULL,
    visit_detail_concept_id INT NOT NULL,
    visit_detail_start_date DATE NOT NULL,
    visit_detail_start_datetime DATETIME NULL,
    visit_detail_end_date DATE NOT NULL,
    visit_detail_end_datetime DATETIME NULL,
    visit_detail_type_concept_id INT NOT NULL,
    provider_id INT NULL,
    care_site_id INT NULL,
    visit_detail_source_value VARCHAR(50) NULL,
    visit_detail_source_concept_id INT NULL,
    admitted_from_concept_id INT NULL,
    admitted_from_source_value VARCHAR(50) NULL,
    discharged_to_source_value VARCHAR(50) NULL,
    discharged_to_concept_id INT NULL,
    preceding_visit_detail_id INT NULL,
    parent_visit_detail_id INT NULL,
    visit_occurrence_id INT NOT NULL
);

CREATE TABLE dbo.CONDITION_OCCURRENCE (
    condition_occurrence_id INT NOT NULL,
    person_id INT NOT NULL,
    condition_concept_id INT NOT NULL,
    condition_start_date DATE NOT NULL,
    condition_start_datetime DATETIME NULL,
    condition_end_date DATE NULL,
    condition_end_datetime DATETIME NULL,
    condition_type_concept_id INT NOT NULL,
    condition_status_concept_id INT NULL,
    stop_reason VARCHAR(20) NULL,
    provider_id INT NULL,
    visit_occurrence_id INT NULL,
    visit_detail_id INT NULL,
    condition_source_value VARCHAR(50) NULL,
    condition_source_concept_id INT NULL,
    condition_status_source_value VARCHAR(50) NULL
);

CREATE TABLE dbo.DRUG_EXPOSURE (
    drug_exposure_id INT NOT NULL,
    person_id INT NOT NULL,
    drug_concept_id INT NOT NULL,
    drug_exposure_start_date DATE NOT NULL,
    drug_exposure_start_datetime DATETIME NULL,
    drug_exposure_end_date DATE NOT NULL,
    drug_exposure_end_datetime DATETIME NULL,
    verbatim_end_date DATE NULL,
    drug_type_concept_id INT NOT NULL,
    stop_reason VARCHAR(20) NULL,
    refills INT NULL,
    quantity FLOAT NULL,
    days_supply INT NULL,
    sig VARCHAR(MAX) NULL,
    route_concept_id INT NULL,
    lot_number VARCHAR(50) NULL,
    provider_id INT NULL,
    visit_occurrence_id INT NULL,
    visit_detail_id INT NULL,
    drug_source_value VARCHAR(50) NULL,
    drug_source_concept_id INT NULL,
    route_source_value VARCHAR(50) NULL,
    dose_unit_source_value VARCHAR(50) NULL
);

/* --- VOCABULARY TABLES (required before FKs) --- */

CREATE TABLE dbo.CONCEPT (
    concept_id INT NOT NULL,
    concept_name VARCHAR(255) NOT NULL,
    domain_id VARCHAR(20) NOT NULL,
    vocabulary_id VARCHAR(20) NOT NULL,
    concept_class_id VARCHAR(20) NOT NULL,
    standard_concept VARCHAR(1) NULL,
    concept_code VARCHAR(50) NOT NULL,
    valid_start_date DATE NOT NULL,
    valid_end_date DATE NOT NULL,
    invalid_reason VARCHAR(1) NULL
);

CREATE TABLE dbo.VOCABULARY (
    vocabulary_id VARCHAR(20) NOT NULL,
    vocabulary_name VARCHAR(255) NOT NULL,
    vocabulary_reference VARCHAR(255) NULL,
    vocabulary_version VARCHAR(255) NULL,
    vocabulary_concept_id INT NOT NULL
);

CREATE TABLE dbo.DOMAIN (
    domain_id VARCHAR(20) NOT NULL,
    domain_name VARCHAR(255) NOT NULL,
    domain_concept_id INT NOT NULL
);

CREATE TABLE dbo.CONCEPT_CLASS (
    concept_class_id VARCHAR(20) NOT NULL,
    concept_class_name VARCHAR(255) NOT NULL,
    concept_class_concept_id INT NOT NULL
);

CREATE TABLE dbo.RELATIONSHIP (
    relationship_id VARCHAR(20) NOT NULL,
    relationship_name VARCHAR(255) NOT NULL,
    is_hierarchical VARCHAR(1) NOT NULL,
    defines_ancestry VARCHAR(1) NOT NULL,
    reverse_relationship_id VARCHAR(20) NOT NULL,
    relationship_concept_id INT NOT NULL
);

/* ============================================================
   PRIMARY KEYS
============================================================ */

ALTER TABLE dbo.PERSON ADD CONSTRAINT PK_PERSON PRIMARY KEY NONCLUSTERED (person_id);
ALTER TABLE dbo.OBSERVATION_PERIOD ADD CONSTRAINT PK_OBSERVATION_PERIOD PRIMARY KEY NONCLUSTERED (observation_period_id);
ALTER TABLE dbo.VISIT_OCCURRENCE ADD CONSTRAINT PK_VISIT_OCCURRENCE PRIMARY KEY NONCLUSTERED (visit_occurrence_id);
ALTER TABLE dbo.VISIT_DETAIL ADD CONSTRAINT PK_VISIT_DETAIL PRIMARY KEY NONCLUSTERED (visit_detail_id);
ALTER TABLE dbo.CONDITION_OCCURRENCE ADD CONSTRAINT PK_CONDITION_OCCURRENCE PRIMARY KEY NONCLUSTERED (condition_occurrence_id);
ALTER TABLE dbo.DRUG_EXPOSURE ADD CONSTRAINT PK_DRUG_EXPOSURE PRIMARY KEY NONCLUSTERED (drug_exposure_id);

ALTER TABLE dbo.CONCEPT ADD CONSTRAINT PK_CONCEPT PRIMARY KEY NONCLUSTERED (concept_id);
ALTER TABLE dbo.VOCABULARY ADD CONSTRAINT PK_VOCABULARY PRIMARY KEY NONCLUSTERED (vocabulary_id);
ALTER TABLE dbo.DOMAIN ADD CONSTRAINT PK_DOMAIN PRIMARY KEY NONCLUSTERED (domain_id);
ALTER TABLE dbo.CONCEPT_CLASS ADD CONSTRAINT PK_CONCEPT_CLASS PRIMARY KEY NONCLUSTERED (concept_class_id);
ALTER TABLE dbo.RELATIONSHIP ADD CONSTRAINT PK_RELATIONSHIP PRIMARY KEY NONCLUSTERED (relationship_id);

/* ============================================================
   INDEXES
============================================================ */

CREATE CLUSTERED INDEX IDX_PERSON_ID ON dbo.PERSON (person_id);
CREATE INDEX IDX_PERSON_GENDER ON dbo.PERSON (gender_concept_id);

CREATE CLUSTERED INDEX IDX_VISIT_PERSON ON dbo.VISIT_OCCURRENCE (person_id);
CREATE INDEX IDX_VISIT_CONCEPT ON dbo.VISIT_OCCURRENCE (visit_concept_id);

CREATE CLUSTERED INDEX IDX_CONDITION_PERSON ON dbo.CONDITION_OCCURRENCE (person_id);
CREATE INDEX IDX_CONDITION_CONCEPT ON dbo.CONDITION_OCCURRENCE (condition_concept_id);

CREATE CLUSTERED INDEX IDX_DRUG_PERSON ON dbo.DRUG_EXPOSURE (person_id);
CREATE INDEX IDX_DRUG_CONCEPT ON dbo.DRUG_EXPOSURE (drug_concept_id);

CREATE CLUSTERED INDEX IDX_CONCEPT_ID ON dbo.CONCEPT (concept_id);
CREATE INDEX IDX_CONCEPT_CODE ON dbo.CONCEPT (concept_code);

/* ============================================================
   FOREIGN KEYS
============================================================ */

ALTER TABLE dbo.PERSON
ADD CONSTRAINT FK_PERSON_GENDER FOREIGN KEY (gender_concept_id) REFERENCES dbo.CONCEPT(concept_id);

ALTER TABLE dbo.PERSON
ADD CONSTRAINT FK_PERSON_RACE FOREIGN KEY (race_concept_id) REFERENCES dbo.CONCEPT(concept_id);

ALTER TABLE dbo.PERSON
ADD CONSTRAINT FK_PERSON_ETHNICITY FOREIGN KEY (ethnicity_concept_id) REFERENCES dbo.CONCEPT(concept_id);

ALTER TABLE dbo.OBSERVATION_PERIOD
ADD CONSTRAINT FK_OBSERVATION_PERSON FOREIGN KEY (person_id) REFERENCES dbo.PERSON(person_id);

ALTER TABLE dbo.VISIT_OCCURRENCE
ADD CONSTRAINT FK_VISIT_PERSON FOREIGN KEY (person_id) REFERENCES dbo.PERSON(person_id);

ALTER TABLE dbo.VISIT_OCCURRENCE
ADD CONSTRAINT FK_VISIT_CONCEPT FOREIGN KEY (visit_concept_id) REFERENCES dbo.CONCEPT(concept_id);

ALTER TABLE dbo.CONDITION_OCCURRENCE
ADD CONSTRAINT FK_CONDITION_PERSON FOREIGN KEY (person_id) REFERENCES dbo.PERSON(person_id);

ALTER TABLE dbo.CONDITION_OCCURRENCE
ADD CONSTRAINT FK_CONDITION_CONCEPT FOREIGN KEY (condition_concept_id) REFERENCES dbo.CONCEPT(concept_id);

ALTER TABLE dbo.DRUG_EXPOSURE
ADD CONSTRAINT FK_DRUG_PERSON FOREIGN KEY (person_id) REFERENCES dbo.PERSON(person_id);

ALTER TABLE dbo.DRUG_EXPOSURE
ADD CONSTRAINT FK_DRUG_CONCEPT FOREIGN KEY (drug_concept_id) REFERENCES dbo.CONCEPT(concept_id);
