-- source: CRM.tq_crm.gfc_fk_index_check  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'owner')    AS owner,
  JSONExtractString(if(op = 'd', before_data, after_data), 'table_name') AS table_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'constraint_name') AS constraint_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'r_owner')  AS r_owner,
  JSONExtractString(if(op = 'd', before_data, after_data), 'r_table_name') AS r_table_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'r_constraint_name') AS r_constraint_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'i_index_owner') AS i_index_owner,
  JSONExtractString(if(op = 'd', before_data, after_data), 'i_index_name') AS i_index_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'i_status') AS i_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'i_column_list') AS i_column_list,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'gfc_fk_index_check'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
