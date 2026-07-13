-- source: COP.tq_crm.tqc_web_product_details  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWPD_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TWPD_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'twpd_clnt_code')) AS twpd_clnt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWPD_TWP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TWPD_TWP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'twpd_twp_code')) AS twpd_twp_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWPD_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TWPD_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'twpd_usr_code')) AS twpd_usr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWPD_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'TWPD_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'twpd_username')) AS twpd_username,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWPD_DR_LIMIT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TWPD_DR_LIMIT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'twpd_dr_limit')) AS twpd_dr_limit,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWPD_CR_LIMIT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TWPD_CR_LIMIT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'twpd_cr_limit')) AS twpd_cr_limit,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWPD_POLICY_USE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TWPD_POLICY_USE'), JSONExtractString(if(op = 'd', before_data, after_data), 'twpd_policy_use')) AS twpd_policy_use,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWPD_ENDOS_USE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TWPD_ENDOS_USE'), JSONExtractString(if(op = 'd', before_data, after_data), 'twpd_endos_use')) AS twpd_endos_use,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWPD_CLNA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TWPD_CLNA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'twpd_clna_code')) AS twpd_clna_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_web_product_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
