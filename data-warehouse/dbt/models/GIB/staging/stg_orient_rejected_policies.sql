-- source: GIB.tq_gis.orient_rejected_policies  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'orient_current_polic') AS orient_current_polic,
  JSONExtractString(if(op = 'd', before_data, after_data), 'orient_from') AS orient_from,
  JSONExtractString(if(op = 'd', before_data, after_data), 'orient_to') AS orient_to,
  JSONExtractString(if(op = 'd', before_data, after_data), 'orient_new_policy_nu') AS orient_new_policy_nu,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'orient_rejected_policies'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
