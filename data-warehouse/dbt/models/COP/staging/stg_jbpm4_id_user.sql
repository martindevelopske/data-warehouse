-- source: COP.tq_crm.jbpm4_id_user  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'DBID_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DBID_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbid_')) AS dbid_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DBVERSION_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DBVERSION_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbversion_')) AS dbversion_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ID_'), JSONExtractString(if(op = 'd', before_data, after_data), 'ID_'), JSONExtractString(if(op = 'd', before_data, after_data), 'id_')) AS id_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PASSWORD_'), JSONExtractString(if(op = 'd', before_data, after_data), 'PASSWORD_'), JSONExtractString(if(op = 'd', before_data, after_data), 'password_')) AS password_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GIVENNAME_'), JSONExtractString(if(op = 'd', before_data, after_data), 'GIVENNAME_'), JSONExtractString(if(op = 'd', before_data, after_data), 'givenname_')) AS givenname_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FAMILYNAME_'), JSONExtractString(if(op = 'd', before_data, after_data), 'FAMILYNAME_'), JSONExtractString(if(op = 'd', before_data, after_data), 'familyname_')) AS familyname_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BUSINESSEMAIL_'), JSONExtractString(if(op = 'd', before_data, after_data), 'BUSINESSEMAIL_'), JSONExtractString(if(op = 'd', before_data, after_data), 'businessemail_')) AS businessemail_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'jbpm4_id_user'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
