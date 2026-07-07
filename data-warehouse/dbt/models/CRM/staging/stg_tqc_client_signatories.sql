-- source: CRM.tq_crm.tqc_client_signatories  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clnsig_code') AS clnsig_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnsig_address') AS clnsig_address,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clnsig_clnt_code') AS clnsig_clnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnsig_date_of_birth') AS clnsig_date_of_birth,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnsig_email') AS clnsig_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnsig_gender') AS clnsig_gender,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnsig_means_of_id') AS clnsig_means_of_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnsig_means_of_id_val') AS clnsig_means_of_id_val,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnsig_name') AS clnsig_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnsig_nationality') AS clnsig_nationality,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnsig_occupation') AS clnsig_occupation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnsig_phone_no') AS clnsig_phone_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnsig_place_of_birth') AS clnsig_place_of_birth,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnsig_pob_country') AS clnsig_pob_country,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnsig_pob_state') AS clnsig_pob_state,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnsig_pob_town') AS clnsig_pob_town,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnsig_source_of_income') AS clnsig_source_of_income,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnsig_tax_no') AS clnsig_tax_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnsig_title') AS clnsig_title,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_client_signatories'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
