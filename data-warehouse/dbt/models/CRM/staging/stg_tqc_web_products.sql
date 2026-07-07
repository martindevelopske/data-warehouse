-- source: CRM.tq_crm.tqc_web_products  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'twp_code')  AS twp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'twp_twpc_code') AS twp_twpc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'twp_prod_code') AS twp_prod_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'twp_prod_desc') AS twp_prod_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'twp_bind_code') AS twp_bind_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'twp_binder') AS twp_binder,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'twp_agn_code') AS twp_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'twp_aga_code') AS twp_aga_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'twp_application_form') AS twp_application_form,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_web_products'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
