-- source: GIB.tq_gis.jbpm4_job_gis  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbid_')     AS dbid_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'class_')   AS class_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbversion_') AS dbversion_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'duedate_') AS duedate_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'state_')   AS state_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'isexclusive_') AS isexclusive_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lockowner_') AS lockowner_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lockexptime_') AS lockexptime_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'exception_') AS exception_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'retries_')  AS retries_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'processinstance_') AS processinstance_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'execution_') AS execution_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfg_')      AS cfg_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'signal_')  AS signal_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'event_')   AS event_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'repeat_')  AS repeat_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'jbpm4_job_gis'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
