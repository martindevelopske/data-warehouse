-- source: GIB.tq_gis.gin_unfinished_policies  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'gufp_user') AS gufp_user,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gufp_pol_batch_no') AS gufp_pol_batch_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_unfinished_policies'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
