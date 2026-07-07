-- source: CRM.tq_crm.tqc_payment_details  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmtd_code') AS pmtd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmtd_party_code') AS pmtd_party_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmtd_bbr_code') AS pmtd_bbr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmtd_cur_code') AS pmtd_cur_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pmtd_account_no') AS pmtd_account_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pmtd_wef_date') AS pmtd_wef_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pmtd_wet_date') AS pmtd_wet_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pmtd_mpay_no') AS pmtd_mpay_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pmtd_dafault_channel') AS pmtd_dafault_channel,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pmtd_modified_by') AS pmtd_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pmtd_modified_date') AS pmtd_modified_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pmtd_created_date') AS pmtd_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pmtd_created_by') AS pmtd_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pmtd_iban_no') AS pmtd_iban_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pmtd_swift_code') AS pmtd_swift_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pmtd_vat_applicable') AS pmtd_vat_applicable,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pmtd_commission_allowed') AS pmtd_commission_allowed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pmtd_credit_allowed') AS pmtd_credit_allowed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pmtd_commission_status_date') AS pmtd_commission_status_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pmtd_commission_effective_date') AS pmtd_commission_effective_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmtd_credit_limit') AS pmtd_credit_limit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pmtd_tax_authority_code') AS pmtd_tax_authority_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pmtd_payment_terms') AS pmtd_payment_terms,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pmtd_payment_frequency') AS pmtd_payment_frequency,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pmtd_payment_mode') AS pmtd_payment_mode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pmtd_gl_account_number') AS pmtd_gl_account_number,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmtd_withholding_tax') AS pmtd_withholding_tax,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pmtd_withholding_tax_applicable') AS pmtd_withholding_tax_applicable,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pmtd_tpa_code') AS pmtd_tpa_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_payment_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
