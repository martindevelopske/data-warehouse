-- source: CRM.tq_crm.tqc_client_attributes  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tca_code')  AS tca_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tca_attribute_name') AS tca_attribute_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tca_att_desc') AS tca_att_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tca_prompt') AS tca_prompt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tca_att_range') AS tca_att_range,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tca_att_type_input') AS tca_att_type_input,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tca_col_name') AS tca_col_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tca_table_name') AS tca_table_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_client_attributes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
