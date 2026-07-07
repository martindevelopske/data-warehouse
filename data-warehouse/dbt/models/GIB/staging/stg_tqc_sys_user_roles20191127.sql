-- source: GIB.tq_gis.tqc_sys_user_roles20191127  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrr_usr_code') AS usrr_usr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrr_srls_code') AS usrr_srls_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usrr_grant_date') AS usrr_grant_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usrr_revoke_date') AS usrr_revoke_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrr_grant_by_usr_code') AS usrr_grant_by_usr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrr_revoke_by_usr_code') AS usrr_revoke_by_usr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usrr_revoke_by_usr_name') AS usrr_revoke_by_usr_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tqc_sys_user_roles20191127'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
