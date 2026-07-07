-- source: CRM.tq_crm.tqc_web_product_details  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'twpd_clnt_code') AS twpd_clnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'twpd_twp_code') AS twpd_twp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'twpd_usr_code') AS twpd_usr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'twpd_username') AS twpd_username,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'twpd_dr_limit') AS twpd_dr_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'twpd_cr_limit') AS twpd_cr_limit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'twpd_policy_use') AS twpd_policy_use,
  JSONExtractString(if(op = 'd', before_data, after_data), 'twpd_endos_use') AS twpd_endos_use,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'twpd_clna_code') AS twpd_clna_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_web_product_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
