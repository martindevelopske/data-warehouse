-- source: GIB.tq_gis.load_dup_risk  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'policy_rsk') AS policy_rsk,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'batchno')   AS batchno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dup_rec')   AS dup_rec,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'load_dup_risk'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
