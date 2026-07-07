-- source: CRM.tq_crm.tqc_prospect_sales_stages  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pss_code')  AS pss_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pss_sht_desc') AS pss_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pss_name') AS pss_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pss_description') AS pss_description,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pss_order') AS pss_order,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pss_status') AS pss_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pss_created_by') AS pss_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pss_created_date') AS pss_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pss_modified_by') AS pss_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pss_modified_date') AS pss_modified_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_prospect_sales_stages'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
