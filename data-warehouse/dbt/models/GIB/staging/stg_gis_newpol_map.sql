-- source: GIB.tq_gis.gis_newpol_map  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_policy_no') AS pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_old_policy_number') AS pol_old_policy_number,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gis_newpol_map'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
