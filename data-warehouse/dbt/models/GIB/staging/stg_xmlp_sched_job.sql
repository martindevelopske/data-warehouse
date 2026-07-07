-- source: GIB.tq_gis.xmlp_sched_job  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'last_updated') AS last_updated,
  JSONExtractString(if(op = 'd', before_data, after_data), 'created')  AS created,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bursting_parameters') AS bursting_parameters,
  JSONExtractString(if(op = 'd', before_data, after_data), 'delivery_parameters') AS delivery_parameters,
  JSONExtractString(if(op = 'd', before_data, after_data), 'schedule_parameters') AS schedule_parameters,
  JSONExtractString(if(op = 'd', before_data, after_data), 'report_parameters') AS report_parameters,
  JSONExtractString(if(op = 'd', before_data, after_data), 'locale')   AS locale,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xschurl')  AS xschurl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'delivery_description') AS delivery_description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'schedule_description') AS schedule_description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'end_date') AS end_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'start_date') AS start_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bursting') AS bursting,
  JSONExtractString(if(op = 'd', before_data, after_data), 'shared_option') AS shared_option,
  JSONExtractString(if(op = 'd', before_data, after_data), 'run_type') AS run_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'user_description') AS user_description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'user_job_name') AS user_job_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'issuer')   AS issuer,
  JSONExtractString(if(op = 'd', before_data, after_data), 'owner')    AS owner,
  JSONExtractString(if(op = 'd', before_data, after_data), 'report_url') AS report_url,
  JSONExtractString(if(op = 'd', before_data, after_data), 'job_group') AS job_group,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'job_id')    AS job_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'xmlp_sched_job'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
