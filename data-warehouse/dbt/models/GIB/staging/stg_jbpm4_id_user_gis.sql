-- source: GIB.tq_gis.jbpm4_id_user_gis  topic: GIB_tq_gis_reference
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
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'jbpm4_id_user_gis'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
