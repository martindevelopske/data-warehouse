-- source: GIB.tq_gis.gin_diary_details  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'diad_code') AS diad_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'diad_task') AS diad_task,
  JSONExtractString(if(op = 'd', before_data, after_data), 'diad_log_dt') AS diad_log_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'diad_action_expt_dt') AS diad_action_expt_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'diad_action_actual_dt') AS diad_action_actual_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'diad_reminder_dt') AS diad_reminder_dt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'diad_pct_complete') AS diad_pct_complete,
  JSONExtractString(if(op = 'd', before_data, after_data), 'diad_remarks') AS diad_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'diad_pol_ren_endos_no') AS diad_pol_ren_endos_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'diad_cmb_claim_no') AS diad_cmb_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'diad_usr_name') AS diad_usr_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'diad_pol_client_policy_no') AS diad_pol_client_policy_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_diary_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
