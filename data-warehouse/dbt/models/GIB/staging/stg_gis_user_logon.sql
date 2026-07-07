-- source: GIB.tq_gis.gis_user_logon  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ua_session_id') AS ua_session_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ua_usr_id') AS ua_usr_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ua_logon_dt') AS ua_logon_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ua_logout_dt') AS ua_logout_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ua_usr_orgnl_pwd') AS ua_usr_orgnl_pwd,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gis_user_logon'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
