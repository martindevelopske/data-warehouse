-- source: GIB.tq_gis.gin_inflation_print  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gip_pol_batch_no') AS gip_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gip_user') AS gip_user,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gip_code')  AS gip_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_inflation_print'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
