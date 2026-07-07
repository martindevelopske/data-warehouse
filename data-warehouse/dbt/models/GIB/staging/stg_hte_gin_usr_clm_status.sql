-- source: GIB.tq_gis.hte_gin_usr_clm_status  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ucls_code') AS ucls_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ucls_organization_code') AS ucls_organization_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ucls_review_period') AS ucls_review_period,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ucls_version') AS ucls_version,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ucls_desc') AS ucls_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ucls_review_type') AS ucls_review_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ucls_sht_desc') AS ucls_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ucls_status') AS ucls_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_usr_clm_status'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
