-- source: CRM.tq_crm.tqc_campaign_products  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpro_code') AS cpro_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpro_pro_code') AS cpro_pro_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpro_sht_desc') AS cpro_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpro_cmp_code') AS cpro_cmp_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_campaign_products'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
