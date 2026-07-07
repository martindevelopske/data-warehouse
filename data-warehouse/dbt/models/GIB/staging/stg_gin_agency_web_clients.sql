-- source: GIB.tq_gis.gin_agency_web_clients  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'awc_code') AS awc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awc_sht_desc') AS awc_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awc_name') AS awc_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awc_id_reg_no') AS awc_id_reg_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awc_dob')  AS awc_dob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awc_pin')  AS awc_pin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awc_physical_addrs') AS awc_physical_addrs,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awc_postal_addrs') AS awc_postal_addrs,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awc_email_addrs') AS awc_email_addrs,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awc_status') AS awc_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awc_type') AS awc_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awc_sms_tel') AS awc_sms_tel,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awc_other_names') AS awc_other_names,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awc_sms_tel2') AS awc_sms_tel2,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awc_tel2') AS awc_tel2,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awc_tel')  AS awc_tel,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awc_town') AS awc_town,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awc_country') AS awc_country,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awc_gender') AS awc_gender,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awc_occupation') AS awc_occupation,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'awc_brk_id') AS awc_brk_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_agency_web_clients'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
