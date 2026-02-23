-- =====================================
-- Build enriched claim-level features
-- =====================================

CREATE OR REPLACE TABLE `bpjs-kediri.enriched.claims_enriched` AS
SELECT
    *,
    
    -- Placeholder columns (to be defined)
    NULL AS los,
    NULL AS payment_ratio,
    NULL AS severity_23_flag,
    NULL AS care_class_upgrade,
    NULL AS topup_flag

FROM `bpjs-kediri.staging.claims_clean`;