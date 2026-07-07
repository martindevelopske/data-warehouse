-- source: GIB.tq_gis.hte_gin_sequence_flow  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sqf_code')  AS sqf_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sqf_condition') AS sqf_condition,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sqf_processid') AS sqf_processid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sqf_source') AS sqf_source,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sqf_target') AS sqf_target,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_sequence_flow'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
