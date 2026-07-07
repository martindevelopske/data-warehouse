-- source: CRM.tq_crm.tqc_agency_products  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnp_code') AS agnp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnp_agn_code') AS agnp_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnp_prod_code') AS agnp_prod_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_agency_products'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
