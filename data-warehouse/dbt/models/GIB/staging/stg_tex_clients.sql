-- source: GIB.tq_gis.tex_clients  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clnt_code') AS clnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_brn_code') AS clnt_brn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_type') AS clnt_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_sht_desc') AS clnt_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_cntct_name_1') AS clnt_cntct_name_1,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_country') AS clnt_country,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_postal_addrs') AS clnt_postal_addrs,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_dob') AS clnt_dob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_email_addrs') AS clnt_email_addrs,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_fax') AS clnt_fax,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_name') AS clnt_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_gender') AS clnt_gender,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_id_reg_no') AS clnt_id_reg_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_marital_status') AS clnt_marital_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clnt_nationality_code') AS clnt_nationality_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_occupation') AS clnt_occupation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_other_names') AS clnt_other_names,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_sms_tel') AS clnt_sms_tel,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_physical_addrs') AS clnt_physical_addrs,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_old_accnt_no') AS clnt_old_accnt_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_street') AS clnt_street,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_surname') AS clnt_surname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_tel') AS clnt_tel,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_tel2') AS clnt_tel2,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_pin') AS clnt_pin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_website') AS clnt_website,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clnt_agn_code') AS clnt_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clnt_twn_code') AS clnt_twn_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tex_clients'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
