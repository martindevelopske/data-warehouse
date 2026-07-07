-- source: GIB.tq_gis.tex_users  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usr_id')    AS usr_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_approved') AS usr_approved,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_client_id') AS usr_client_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_date_registered') AS usr_date_registered,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_date_status_changed') AS usr_date_status_changed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_email') AS usr_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_change_pwd') AS usr_change_pwd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_is_admin') AS usr_is_admin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_is_super_admin') AS usr_is_super_admin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_last_login') AS usr_last_login,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_last_chng_date') AS usr_last_chng_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_locked') AS usr_locked,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_name') AS usr_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_password') AS usr_password,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usr_retry_count') AS usr_retry_count,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_username') AS usr_username,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usr_organization_id') AS usr_organization_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usr_relationship_id') AS usr_relationship_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tex_users'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
