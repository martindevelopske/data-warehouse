-- source: GIB.tq_gis.gin_usr_clm_status  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ucls_code') AS ucls_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ucls_desc') AS ucls_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ucls_review_period') AS ucls_review_period,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ucls_review_type') AS ucls_review_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ucls_mandatory') AS ucls_mandatory,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_usr_clm_status'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
