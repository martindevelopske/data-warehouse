-- source: GIB.tq_gis.act_ru_batch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'id_')      AS id_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rev_')      AS rev_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'type_')    AS type_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'total_jobs_') AS total_jobs_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'jobs_created_') AS jobs_created_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'jobs_per_seed_') AS jobs_per_seed_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'invocations_per_job_') AS invocations_per_job_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'seed_job_def_id_') AS seed_job_def_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'batch_job_def_id_') AS batch_job_def_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'monitor_job_def_id_') AS monitor_job_def_id_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'suspension_state_') AS suspension_state_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'configuration_') AS configuration_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tenant_id_') AS tenant_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'create_user_id_') AS create_user_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'start_time_') AS start_time_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'exec_start_time_') AS exec_start_time_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'act_ru_batch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
