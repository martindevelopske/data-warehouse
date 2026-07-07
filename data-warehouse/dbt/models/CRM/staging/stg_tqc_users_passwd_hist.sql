-- source: CRM.tq_crm.tqc_users_passwd_hist  topic: CRM_tq_crm_low
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrph_code') AS usrph_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrph_usr_code') AS usrph_usr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usrph_usr_username') AS usrph_usr_username,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_pwd')  AS usr_pwd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_pwd_change_dt') AS usr_pwd_change_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_pwd_change_by') AS usr_pwd_change_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_low
WHERE source_table = 'tqc_users_passwd_hist'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
