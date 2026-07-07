-- source: CRM.tq_crm.tqc_client_cr12_dtls  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cr12_code') AS cr12_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_clnt_code') AS cr12_clnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_caml_code') AS cr12_caml_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_cert_ref_no') AS cr12_cert_ref_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_cert_reg_yr') AS cr12_cert_reg_yr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_created_by') AS cr12_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_created_date') AS cr12_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_modified_by') AS cr12_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_modified_date') AS cr12_modified_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_cert_name') AS cr12_cert_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_address') AS cr12_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_category') AS cr12_category,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cr12_wlth_code') AS cr12_wlth_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_dir_name') AS cr12_dir_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_dir_idregno') AS cr12_dir_idregno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_dir_dob') AS cr12_dir_dob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_dir_title') AS cr12_dir_title,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_client_cr12_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
