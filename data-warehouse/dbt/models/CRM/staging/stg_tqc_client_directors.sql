-- source: CRM.tq_crm.tqc_client_directors  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clntdir_code') AS clntdir_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clntdir_clnt_code') AS clntdir_clnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clntdir_year') AS clntdir_year,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntdir_name') AS clntdir_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntdir_qualifications') AS clntdir_qualifications,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clntdir_pct_holdg') AS clntdir_pct_holdg,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntdir_designation') AS clntdir_designation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntdir_address') AS clntdir_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntdir_date_of_birth') AS clntdir_date_of_birth,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntdir_email') AS clntdir_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntdir_gender') AS clntdir_gender,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntdir_means_of_id') AS clntdir_means_of_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntdir_means_of_id_val') AS clntdir_means_of_id_val,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntdir_nationality') AS clntdir_nationality,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntdir_occupation') AS clntdir_occupation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntdir_phone_no') AS clntdir_phone_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntdir_place_of_birth') AS clntdir_place_of_birth,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntdir_pobcountry') AS clntdir_pobcountry,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntdir_pobstate') AS clntdir_pobstate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntdir_pobtown') AS clntdir_pobtown,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntdir_source_of_income') AS clntdir_source_of_income,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntdir_tax_no') AS clntdir_tax_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntdir_title') AS clntdir_title,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_client_directors'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
