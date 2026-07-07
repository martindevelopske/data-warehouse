-- source: GIB.tq_gis.smp_job_task_instance_  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'id')        AS id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'owner')    AS owner,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'task_level') AS task_level,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'task_sequence') AS task_sequence,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clsid')    AS clsid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'display_name') AS display_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'length')    AS length,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'smp_job_task_instance_'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
