-- source: GIB.tq_gis.api_web_client_rec  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clntw_id')  AS clntw_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clntw_code') AS clntw_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntw_sht_desc') AS clntw_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntw_name') AS clntw_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntw_other_names') AS clntw_other_names,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntw_id_reg_no') AS clntw_id_reg_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntw_dob') AS clntw_dob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntw_pin') AS clntw_pin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntw_physical_addrs') AS clntw_physical_addrs,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntw_postal_addrs') AS clntw_postal_addrs,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntw_email_addrs') AS clntw_email_addrs,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntw_tel') AS clntw_tel,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntw_tel2') AS clntw_tel2,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntw_status') AS clntw_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntw_fax') AS clntw_fax,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntw_type') AS clntw_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clntw_brn_code') AS clntw_brn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntw_request_id') AS clntw_request_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clntw_agnt_code') AS clntw_agnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntw_agnt_sht_desc') AS clntw_agnt_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pilw_agnt_code') AS pilw_agnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntw_town') AS clntw_town,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntw_country') AS clntw_country,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntw_smstel2') AS clntw_smstel2,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntw_smstel') AS clntw_smstel,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntw_occupation') AS clntw_occupation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntw_gender') AS clntw_gender,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'api_web_client_rec'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
