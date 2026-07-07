-- source: CRM.tq_crm.tqc_client_aml_dtls  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'caml_code') AS caml_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'caml_clnt_code') AS caml_clnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'caml_trade_name') AS caml_trade_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'caml_reg_name') AS caml_reg_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'caml_cert_reg_no') AS caml_cert_reg_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'caml_cert_reg_yr') AS caml_cert_reg_yr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'caml_incorp_cou_code') AS caml_incorp_cou_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'caml_parent_cou_code') AS caml_parent_cou_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'caml_sou_code') AS caml_sou_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'caml_created_by') AS caml_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'caml_created_date') AS caml_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'caml_updated_by') AS caml_updated_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'caml_updated_date') AS caml_updated_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'caml_id_type') AS caml_id_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'caml_id_exp_dt') AS caml_id_exp_dt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'caml_citizen_cou_code') AS caml_citizen_cou_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'caml_nationality_cou_code') AS caml_nationality_cou_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'caml_pay_freq') AS caml_pay_freq,
  JSONExtractString(if(op = 'd', before_data, after_data), 'caml_employed_status') AS caml_employed_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'caml_self_employed') AS caml_self_employed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'caml_marital_status') AS caml_marital_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'caml_client_type') AS caml_client_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'caml_account_type') AS caml_account_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'caml_validation_status') AS caml_validation_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'caml_validation_date') AS caml_validation_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'caml_wlth_code') AS caml_wlth_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'caml_ofac_eu_listed') AS caml_ofac_eu_listed,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_client_aml_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
