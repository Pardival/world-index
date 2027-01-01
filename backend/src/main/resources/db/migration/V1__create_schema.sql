CREATE TABLE countries (
    iso3       VARCHAR PRIMARY KEY,
    iso2       VARCHAR,
    name_en    VARCHAR NOT NULL,
    capital    VARCHAR,
    region     VARCHAR,
    subregion  VARCHAR,
    area_km2   NUMERIC,
    latitude   NUMERIC,
    longitude  NUMERIC,
    landlocked BOOLEAN,
    un_member  BOOLEAN,
    currencies VARCHAR,
    languages  VARCHAR,
    borders    VARCHAR,
    flag_emoji VARCHAR
);

CREATE TABLE indicators (
    code              VARCHAR PRIMARY KEY,
    topic             VARCHAR NOT NULL,
    name_en           VARCHAR NOT NULL,
    unit              VARCHAR NOT NULL,
    source            VARCHAR,
    source_code       VARCHAR,
    source_updated_on DATE,
    source_url        VARCHAR
);

CREATE TABLE indicator_values (
    id             BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    country_iso3   VARCHAR NOT NULL REFERENCES countries (iso3),
    indicator_code VARCHAR NOT NULL REFERENCES indicators (code),
    year           INTEGER NOT NULL,
    value          NUMERIC NOT NULL,
    UNIQUE (country_iso3, indicator_code, year)
);

CREATE TABLE leaders (
    id           BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    country_iso3 VARCHAR NOT NULL REFERENCES countries (iso3),
    role         VARCHAR NOT NULL,
    title        VARCHAR NOT NULL,
    name_en      VARCHAR NOT NULL,
    party        VARCHAR,
    start_date   DATE
);

CREATE TABLE stories (
    id           BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    country_iso3 VARCHAR NOT NULL UNIQUE REFERENCES countries (iso3),
    summary      TEXT    NOT NULL,
    source_url   VARCHAR NOT NULL
);
