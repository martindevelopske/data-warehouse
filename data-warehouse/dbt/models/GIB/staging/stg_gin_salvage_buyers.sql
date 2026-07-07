-- source: GIB.tq_gis.gin_salvage_buyers  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sb_code')   AS sb_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sb_id_no') AS sb_id_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sb_dob')    AS sb_dob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sb_address') AS sb_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sb_mail_twn') AS sb_mail_twn,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sb_phone') AS sb_phone,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sb_email') AS sb_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sb_other_names') AS sb_other_names,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sb_surname') AS sb_surname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sb_occupation') AS sb_occupation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sb_zip')   AS sb_zip,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sb_gender') AS sb_gender,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_salvage_buyers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
