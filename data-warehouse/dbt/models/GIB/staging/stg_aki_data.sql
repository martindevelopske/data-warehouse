-- source: GIB.tq_gis.aki_data  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ad_pr_code') AS ad_pr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ad_create_date') AS ad_create_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ad_file_reference') AS ad_file_reference,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ad_trans_ref_date') AS ad_trans_ref_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'aki_data'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
