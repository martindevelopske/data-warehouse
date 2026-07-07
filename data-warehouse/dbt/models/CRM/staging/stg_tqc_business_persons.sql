-- source: CRM.tq_crm.tqc_business_persons  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bpn_code')  AS bpn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bpn_id_no') AS bpn_id_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bpn_address') AS bpn_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bpn_tel')  AS bpn_tel,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bpn_mobile_no') AS bpn_mobile_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bpn_email') AS bpn_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bpn_type') AS bpn_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bpn_zip')  AS bpn_zip,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bpn_town') AS bpn_town,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bpn_cou_code') AS bpn_cou_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bpn_name') AS bpn_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bpn_pin')  AS bpn_pin,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bpn_bbr_code') AS bpn_bbr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bpn_bank_acc_no') AS bpn_bank_acc_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bpn_bbr_swift_code') AS bpn_bbr_swift_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bpn_reg_clmt_code') AS bpn_reg_clmt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bpn_payee_type') AS bpn_payee_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bpn_clnt_code') AS bpn_clnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bpn_spr_code') AS bpn_spr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bpn_agn_code') AS bpn_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bpn_activity_share') AS bpn_activity_share,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bpn_pol_batch_no') AS bpn_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bpn_cld_code') AS bpn_cld_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bpn_created_by') AS bpn_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bpn_created_date') AS bpn_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bpn_modified_by') AS bpn_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bpn_modified_date') AS bpn_modified_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_business_persons'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
