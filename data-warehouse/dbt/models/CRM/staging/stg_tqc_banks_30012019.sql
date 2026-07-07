-- source: CRM.tq_crm.tqc_banks_30012019  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnk_code')  AS bnk_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bnk_bank_name') AS bnk_bank_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bnk_remarks') AS bnk_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bnk_sht_desc') AS bnk_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnk_ddr_code') AS bnk_ddr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dd_format_desc') AS dd_format_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnk_forwarding_bnk_code') AS bnk_forwarding_bnk_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnk_kba_code') AS bnk_kba_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnk_dd_format') AS bnk_dd_format,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bnk_eft_supported') AS bnk_eft_supported,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bnk_negotiated_bank') AS bnk_negotiated_bank,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnk_administration_charge') AS bnk_administration_charge,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnk_accnt_digit_no') AS bnk_accnt_digit_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bnk_class_type') AS bnk_class_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bnk_logo') AS bnk_logo,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnk_accnt_digit_no_2') AS bnk_accnt_digit_no_2,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnk_accnt_digit_no_3') AS bnk_accnt_digit_no_3,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bnk_dd_supported') AS bnk_dd_supported,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bnk_wef')  AS bnk_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bnk_wet')  AS bnk_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bnk_status') AS bnk_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnk_acc_max_no') AS bnk_acc_max_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnk_acc_min_no') AS bnk_acc_min_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnk_cou_code') AS bnk_cou_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnk_org_code') AS bnk_org_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnk_ddi_charge') AS bnk_ddi_charge,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnk_parent_code') AS bnk_parent_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_banks_30012019'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
