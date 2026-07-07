-- source: GIB.tq_gis.gin_account_types  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'act_code')  AS act_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'act_account_type') AS act_account_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'act_type_sht_desc') AS act_type_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'act_wthtx_rate') AS act_wthtx_rate,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_account_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
