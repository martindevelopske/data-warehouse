-- source: CRM.tq_crm.tqc_temp_users  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usr_code')  AS usr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_username') AS usr_username,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_name') AS usr_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_last_date') AS usr_last_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_dt_created') AS usr_dt_created,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_status') AS usr_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_pwd')  AS usr_pwd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_created_by') AS usr_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_email') AS usr_email,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usr_per_rank_id') AS usr_per_rank_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_per_rank_sht_desc') AS usr_per_rank_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usr_per_id') AS usr_per_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_personel_rank') AS usr_personel_rank,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_pwd_changed') AS usr_pwd_changed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_pwd_reset') AS usr_pwd_reset,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usr_login_attempts') AS usr_login_attempts,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_sign') AS usr_sign,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_ref')  AS usr_ref,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_type') AS usr_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_signature') AS usr_signature,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_acct_mgr') AS usr_acct_mgr,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_temp_users'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
