-- source: CRM.tq_crm.product_information  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'product_id') AS product_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'product_name') AS product_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'product_description') AS product_description,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'product_information'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
