-- source: GIB.tq_gis.gin_policy_doc_headers  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdhd_dhd_code') AS pdhd_dhd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdhd_pol_batch_no') AS pdhd_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdhd_pro_code') AS pdhd_pro_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_policy_doc_headers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
