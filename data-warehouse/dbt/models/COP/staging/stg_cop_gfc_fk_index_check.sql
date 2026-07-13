-- source: COP.tq_crm.gfc_fk_index_check  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'OWNER'), JSONExtractString(if(op = 'd', before_data, after_data), 'OWNER'), JSONExtractString(if(op = 'd', before_data, after_data), 'owner')) AS owner,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TABLE_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'TABLE_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'table_name')) AS table_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CONSTRAINT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'CONSTRAINT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'constraint_name')) AS constraint_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'R_OWNER'), JSONExtractString(if(op = 'd', before_data, after_data), 'R_OWNER'), JSONExtractString(if(op = 'd', before_data, after_data), 'r_owner')) AS r_owner,
  if(JSONHas(if(op = 'd', before_data, after_data), 'R_TABLE_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'R_TABLE_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'r_table_name')) AS r_table_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'R_CONSTRAINT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'R_CONSTRAINT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'r_constraint_name')) AS r_constraint_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'I_INDEX_OWNER'), JSONExtractString(if(op = 'd', before_data, after_data), 'I_INDEX_OWNER'), JSONExtractString(if(op = 'd', before_data, after_data), 'i_index_owner')) AS i_index_owner,
  if(JSONHas(if(op = 'd', before_data, after_data), 'I_INDEX_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'I_INDEX_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'i_index_name')) AS i_index_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'I_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'I_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'i_status')) AS i_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'I_COLUMN_LIST'), JSONExtractString(if(op = 'd', before_data, after_data), 'I_COLUMN_LIST'), JSONExtractString(if(op = 'd', before_data, after_data), 'i_column_list')) AS i_column_list,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'gfc_fk_index_check'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
