-- source: GIB.tq_gis.gin_pend_rsn  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prs_code')  AS prs_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prs_sht_desc') AS prs_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prs_desc') AS prs_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prs_lvl')  AS prs_lvl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prs_rst_sht_desc') AS prs_rst_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prs_type') AS prs_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prs_gge_code') AS prs_gge_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_pend_rsn'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
