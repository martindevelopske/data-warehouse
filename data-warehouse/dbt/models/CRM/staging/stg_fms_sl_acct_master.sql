-- source: CRM.tq_crm.fms_sl_acct_master  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sam_code')  AS sam_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sam_sht_desc') AS sam_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sam_name') AS sam_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sam_org_code') AS sam_org_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sam_acc_number') AS sam_acc_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sam_tel_no') AS sam_tel_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sam_postal_address') AS sam_postal_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sam_physical_address') AS sam_physical_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sam_email') AS sam_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sam_pin_no') AS sam_pin_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sam_vat_no') AS sam_vat_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sam_bbr_code') AS sam_bbr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sam_bnk_account_no') AS sam_bnk_account_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sam_active') AS sam_active,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sam_payment_method') AS sam_payment_method,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sam_staff_no') AS sam_staff_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sam_wh_tax_rate') AS sam_wh_tax_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sam_wh_vat_rate') AS sam_wh_vat_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sam_vat_applicable') AS sam_vat_applicable,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sam_vat_applicable_acct') AS sam_vat_applicable_acct,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sam_foreign') AS sam_foreign,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sam_wht_applicable') AS sam_wht_applicable,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sam_wht_applicable_acct') AS sam_wht_applicable_acct,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sam_rltd_prty') AS sam_rltd_prty,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'fms_sl_acct_master'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
