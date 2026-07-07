-- source: GIB.tq_gis.smp_job_  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'id')        AS id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'owner')    AS owner,
  JSONExtractString(if(op = 'd', before_data, after_data), 'name')     AS name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'type')      AS type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'service_id') AS service_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'schedule') AS schedule,
  JSONExtractString(if(op = 'd', before_data, after_data), 'machine_name') AS machine_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'readonly')  AS readonly,
  JSONExtractString(if(op = 'd', before_data, after_data), 'job_description') AS job_description,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fixedit')   AS fixedit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'library')   AS library,
  JSONExtractString(if(op = 'd', before_data, after_data), 'job_tmpscriptfile') AS job_tmpscriptfile,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'smp_job_'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
