-- source: GIB.tq_gis.users_backup  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_id')   AS usr_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_name') AS usr_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_last_date') AS usr_last_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_dt_created') AS usr_dt_created,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_status') AS usr_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_pwd')  AS usr_pwd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_email') AS usr_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_ranking_official') AS usr_ranking_official,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_dept_code') AS usr_dept_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_personel_rank') AS usr_personel_rank,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_sign') AS usr_sign,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_pwd_changed') AS usr_pwd_changed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_pwd_reset') AS usr_pwd_reset,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usr_login_attempts') AS usr_login_attempts,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_ref')  AS usr_ref,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_wef')  AS usr_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_wet')  AS usr_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_staffno') AS usr_staffno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_modified_by') AS usr_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_modified_date') AS usr_modified_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'users_backup'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
