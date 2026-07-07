-- source: GIB.tq_gis.users_password_history  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrph_code') AS usrph_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usrph_usr_id') AS usrph_usr_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_pwd')  AS usr_pwd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_pwd_change_dt') AS usr_pwd_change_dt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'users_password_history'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
