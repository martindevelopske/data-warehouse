-- source: GIB.tq_gis.load_risk  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'policy_rsk') AS policy_rsk,
  JSONExtractString(if(op = 'd', before_data, after_data), 'zone')     AS zone,
  JSONExtractString(if(op = 'd', before_data, after_data), 'accumulatio') AS accumulatio,
  JSONExtractString(if(op = 'd', before_data, after_data), 'risk_index_rsk') AS risk_index_rsk,
  JSONExtractString(if(op = 'd', before_data, after_data), 'risk_schedule_1_rsk') AS risk_schedule_1_rsk,
  JSONExtractString(if(op = 'd', before_data, after_data), 'risk_schedule_2_rsk') AS risk_schedule_2_rsk,
  JSONExtractString(if(op = 'd', before_data, after_data), 'risk_schedule_3_rsk') AS risk_schedule_3_rsk,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'id')        AS id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'batchno')   AS batchno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'polin_cd')  AS polin_cd,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scl')       AS scl,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'load_risk'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
