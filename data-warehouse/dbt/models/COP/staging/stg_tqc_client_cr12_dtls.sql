-- source: COP.tq_crm.tqc_client_cr12_dtls  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CR12_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CR12_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cr12_code')) AS cr12_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CR12_CLNT_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CR12_CLNT_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_clnt_code')) AS cr12_clnt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CR12_CAML_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CR12_CAML_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_caml_code')) AS cr12_caml_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CR12_CERT_REF_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'CR12_CERT_REF_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_cert_ref_no')) AS cr12_cert_ref_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CR12_CERT_REG_YR'), JSONExtractString(if(op = 'd', before_data, after_data), 'CR12_CERT_REG_YR'), JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_cert_reg_yr')) AS cr12_cert_reg_yr,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CR12_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'CR12_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_created_by')) AS cr12_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CR12_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CR12_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_created_date')) AS cr12_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CR12_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'CR12_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_modified_by')) AS cr12_modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CR12_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CR12_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_modified_date')) AS cr12_modified_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CR12_CERT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'CR12_CERT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_cert_name')) AS cr12_cert_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CR12_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'CR12_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_address')) AS cr12_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CR12_CATEGORY'), JSONExtractString(if(op = 'd', before_data, after_data), 'CR12_CATEGORY'), JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_category')) AS cr12_category,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CR12_WLTH_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CR12_WLTH_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cr12_wlth_code')) AS cr12_wlth_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CR12_DIR_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'CR12_DIR_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_dir_name')) AS cr12_dir_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CR12_DIR_IDREGNO'), JSONExtractString(if(op = 'd', before_data, after_data), 'CR12_DIR_IDREGNO'), JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_dir_idregno')) AS cr12_dir_idregno,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CR12_DIR_DOB'), JSONExtractString(if(op = 'd', before_data, after_data), 'CR12_DIR_DOB'), JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_dir_dob')) AS cr12_dir_dob,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CR12_DIR_TITLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CR12_DIR_TITLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_dir_title')) AS cr12_dir_title,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_client_cr12_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
