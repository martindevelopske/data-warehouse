-- source: CRM.tq_crm.jbpm4_id_user  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbid_')     AS dbid_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbversion_') AS dbversion_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'id_')      AS id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'password_') AS password_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'givenname_') AS givenname_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'familyname_') AS familyname_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'businessemail_') AS businessemail_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'jbpm4_id_user'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
