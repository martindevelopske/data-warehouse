-- source: COP.tq_crm.tqc_product_client_attributes  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'PCA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PCA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'pca_code')) AS pca_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PCA_TPA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PCA_TPA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'pca_tpa_code')) AS pca_tpa_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PCA_TCA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PCA_TCA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'pca_tca_code')) AS pca_tca_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PCA_MIN_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'PCA_MIN_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'pca_min_value')) AS pca_min_value,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PCA_MAX_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'PCA_MAX_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'pca_max_value')) AS pca_max_value,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PCA_FIXED_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'PCA_FIXED_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'pca_fixed_value')) AS pca_fixed_value,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_product_client_attributes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
