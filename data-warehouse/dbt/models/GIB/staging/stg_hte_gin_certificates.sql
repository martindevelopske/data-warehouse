-- source: GIB.tq_gis.hte_gin_certificates  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cer_code')  AS cer_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cer_ct_sht_code') AS cer_ct_sht_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_certificates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
