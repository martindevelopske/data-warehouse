-- source: COP.tq_crm.tqc_prospect_sales_stages  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'PSS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PSS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'pss_code')) AS pss_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PSS_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'PSS_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'pss_sht_desc')) AS pss_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PSS_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'PSS_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'pss_name')) AS pss_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PSS_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'PSS_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'pss_description')) AS pss_description,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PSS_ORDER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PSS_ORDER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'pss_order')) AS pss_order,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PSS_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'PSS_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'pss_status')) AS pss_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PSS_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'PSS_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'pss_created_by')) AS pss_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PSS_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'PSS_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'pss_created_date')) AS pss_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PSS_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'PSS_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'pss_modified_by')) AS pss_modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PSS_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'PSS_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'pss_modified_date')) AS pss_modified_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_prospect_sales_stages'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
