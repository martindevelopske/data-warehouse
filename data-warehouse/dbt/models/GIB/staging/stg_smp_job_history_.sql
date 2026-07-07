-- source: GIB.tq_gis.smp_job_history_  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'id')        AS id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'owner')    AS owner,
  JSONExtractString(if(op = 'd', before_data, after_data), 'name')     AS name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'type')      AS type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agent_job_id') AS agent_job_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'status')    AS status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'timestamp') AS timestamp,
  JSONExtractString(if(op = 'd', before_data, after_data), 'destination') AS destination,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'total_params') AS total_params,
  JSONExtractString(if(op = 'd', before_data, after_data), 'parameters') AS parameters,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'output_data') AS output_data,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'execution') AS execution,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'smp_job_history_'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
