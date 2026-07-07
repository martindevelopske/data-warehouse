-- source: GIB.tq_gis.smp_job_library_  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'owner')    AS owner,
  JSONExtractString(if(op = 'd', before_data, after_data), 'libname')  AS libname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'jobname')  AS jobname,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'destinationtype') AS destinationtype,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'jobid')     AS jobid,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'smp_job_library_'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
