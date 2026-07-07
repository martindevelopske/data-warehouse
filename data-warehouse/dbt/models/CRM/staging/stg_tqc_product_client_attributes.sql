-- source: CRM.tq_crm.tqc_product_client_attributes  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pca_code')  AS pca_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pca_tpa_code') AS pca_tpa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pca_tca_code') AS pca_tca_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pca_min_value') AS pca_min_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pca_max_value') AS pca_max_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pca_fixed_value') AS pca_fixed_value,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_product_client_attributes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
