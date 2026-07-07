-- source: GIB.tq_gis.wrong_policies  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'currpolicy') AS currpolicy,
  JSONExtractString(if(op = 'd', before_data, after_data), 'oldpolicy') AS oldpolicy,
  JSONExtractString(if(op = 'd', before_data, after_data), 'newpolicy') AS newpolicy,
  JSONExtractString(if(op = 'd', before_data, after_data), 'newpolicyno') AS newpolicyno,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'wrong_policies'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
