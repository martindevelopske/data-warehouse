-- source: GIB.tq_gis.act_hi_incident  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'id_')      AS id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'proc_def_key_') AS proc_def_key_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'proc_def_id_') AS proc_def_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'root_proc_inst_id_') AS root_proc_inst_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'proc_inst_id_') AS proc_inst_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'execution_id_') AS execution_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'create_time_') AS create_time_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'end_time_') AS end_time_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'incident_msg_') AS incident_msg_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'incident_type_') AS incident_type_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'activity_id_') AS activity_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'failed_activity_id_') AS failed_activity_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cause_incident_id_') AS cause_incident_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'root_cause_incident_id_') AS root_cause_incident_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'configuration_') AS configuration_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'history_configuration_') AS history_configuration_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'incident_state_') AS incident_state_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tenant_id_') AS tenant_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'job_def_id_') AS job_def_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'annotation_') AS annotation_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'removal_time_') AS removal_time_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'act_hi_incident'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
