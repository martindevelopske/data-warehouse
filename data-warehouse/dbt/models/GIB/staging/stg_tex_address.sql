-- source: GIB.tq_gis.tex_address  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'add_code')  AS add_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'add_alternate_tel_no') AS add_alternate_tel_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'add_contact_person') AS add_contact_person,
  JSONExtractString(if(op = 'd', before_data, after_data), 'add_contact_title') AS add_contact_title,
  JSONExtractString(if(op = 'd', before_data, after_data), 'add_email_address') AS add_email_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'add_fax_no') AS add_fax_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'add_tel_no') AS add_tel_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'add_physical_address') AS add_physical_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'add_postal_address') AS add_postal_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'add_street') AS add_street,
  JSONExtractString(if(op = 'd', before_data, after_data), 'add_web_address') AS add_web_address,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'add_twn_code') AS add_twn_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tex_address'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
