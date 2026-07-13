-- source: COP.tq_crm.tqc_client_attributes  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TCA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tca_code')) AS tca_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCA_ATTRIBUTE_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'TCA_ATTRIBUTE_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'tca_attribute_name')) AS tca_attribute_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCA_ATT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'TCA_ATT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'tca_att_desc')) AS tca_att_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCA_PROMPT'), JSONExtractString(if(op = 'd', before_data, after_data), 'TCA_PROMPT'), JSONExtractString(if(op = 'd', before_data, after_data), 'tca_prompt')) AS tca_prompt,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCA_ATT_RANGE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TCA_ATT_RANGE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tca_att_range')) AS tca_att_range,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCA_ATT_TYPE_INPUT'), JSONExtractString(if(op = 'd', before_data, after_data), 'TCA_ATT_TYPE_INPUT'), JSONExtractString(if(op = 'd', before_data, after_data), 'tca_att_type_input')) AS tca_att_type_input,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCA_COL_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'TCA_COL_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'tca_col_name')) AS tca_col_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCA_TABLE_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'TCA_TABLE_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'tca_table_name')) AS tca_table_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_client_attributes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
