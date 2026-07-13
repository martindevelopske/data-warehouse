-- source: COP.tq_crm.tqc_demp_users  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usr_code')) AS usr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USR_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'USR_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'usr_username')) AS usr_username,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USR_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'USR_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'usr_name')) AS usr_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USR_LAST_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'USR_LAST_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'usr_last_date')) AS usr_last_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USR_DT_CREATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'USR_DT_CREATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'usr_dt_created')) AS usr_dt_created,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USR_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'USR_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'usr_status')) AS usr_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USR_PWD'), JSONExtractString(if(op = 'd', before_data, after_data), 'USR_PWD'), JSONExtractString(if(op = 'd', before_data, after_data), 'usr_pwd')) AS usr_pwd,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USR_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'USR_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'usr_created_by')) AS usr_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USR_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'USR_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'usr_email')) AS usr_email,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USR_PER_RANK_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USR_PER_RANK_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usr_per_rank_id')) AS usr_per_rank_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USR_PER_RANK_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'USR_PER_RANK_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'usr_per_rank_sht_desc')) AS usr_per_rank_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USR_PER_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USR_PER_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usr_per_id')) AS usr_per_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USR_PERSONEL_RANK'), JSONExtractString(if(op = 'd', before_data, after_data), 'USR_PERSONEL_RANK'), JSONExtractString(if(op = 'd', before_data, after_data), 'usr_personel_rank')) AS usr_personel_rank,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USR_PWD_CHANGED'), JSONExtractString(if(op = 'd', before_data, after_data), 'USR_PWD_CHANGED'), JSONExtractString(if(op = 'd', before_data, after_data), 'usr_pwd_changed')) AS usr_pwd_changed,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USR_PWD_RESET'), JSONExtractString(if(op = 'd', before_data, after_data), 'USR_PWD_RESET'), JSONExtractString(if(op = 'd', before_data, after_data), 'usr_pwd_reset')) AS usr_pwd_reset,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USR_LOGIN_ATTEMPTS'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USR_LOGIN_ATTEMPTS'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usr_login_attempts')) AS usr_login_attempts,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USR_SIGN'), JSONExtractString(if(op = 'd', before_data, after_data), 'USR_SIGN'), JSONExtractString(if(op = 'd', before_data, after_data), 'usr_sign')) AS usr_sign,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USR_REF'), JSONExtractString(if(op = 'd', before_data, after_data), 'USR_REF'), JSONExtractString(if(op = 'd', before_data, after_data), 'usr_ref')) AS usr_ref,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USR_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'USR_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'usr_type')) AS usr_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USR_SIGNATURE'), JSONExtractString(if(op = 'd', before_data, after_data), 'USR_SIGNATURE'), JSONExtractString(if(op = 'd', before_data, after_data), 'usr_signature')) AS usr_signature,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USR_ACCT_MGR'), JSONExtractString(if(op = 'd', before_data, after_data), 'USR_ACCT_MGR'), JSONExtractString(if(op = 'd', before_data, after_data), 'usr_acct_mgr')) AS usr_acct_mgr,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_demp_users'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
