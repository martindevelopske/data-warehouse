-- source: GIB.tq_gis.smp_job_instance_  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'id')        AS id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'owner')    AS owner,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agent_job_id') AS agent_job_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'node')     AS node,
  JSONExtractString(if(op = 'd', before_data, after_data), 'destination') AS destination,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'destination_type') AS destination_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'status')    AS status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'next_execution') AS next_execution,
  JSONExtractString(if(op = 'd', before_data, after_data), 'parameters') AS parameters,
  JSONExtractString(if(op = 'd', before_data, after_data), 'group_name') AS group_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'state')    AS state,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'execution') AS execution,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'smp_job_instance_'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
