-- source: CRM.tq_crm.tqc_product_attributes  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpa_code')  AS tpa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpa_system') AS tpa_system,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpa_prod_code') AS tpa_prod_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tpa_prod_shtdesc') AS tpa_prod_shtdesc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tpa_prod_desc') AS tpa_prod_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tpa_prod_narration') AS tpa_prod_narration,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_product_attributes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
