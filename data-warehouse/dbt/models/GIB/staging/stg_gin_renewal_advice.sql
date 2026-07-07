-- source: GIB.tq_gis.gin_renewal_advice  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gra_pol_batch_no') AS gra_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gra_user') AS gra_user,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gra_user_name') AS gra_user_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_renewal_advice'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
