-- =====================================
-- Build staging table
-- =====================================

CREATE OR REPLACE TABLE `bpjs-kediri.staging.claims_clean` AS
SELECT
    *
FROM `bpjs-kediri.raw.claims_raw`;