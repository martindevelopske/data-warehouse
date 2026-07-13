-- source: COP.tq_crm.hte_field_mandatory_by_key  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'FMBK_FIELD_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'FMBK_FIELD_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'fmbk_field_id')) AS fmbk_field_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FMBK_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'FMBK_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'fmbk_id')) AS fmbk_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FMBK_KEY_IDENTIFIER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'FMBK_KEY_IDENTIFIER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'fmbk_key_identifier')) AS fmbk_key_identifier,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FMBK_FILTER_KEY'), JSONExtractString(if(op = 'd', before_data, after_data), 'FMBK_FILTER_KEY'), JSONExtractString(if(op = 'd', before_data, after_data), 'fmbk_filter_key')) AS fmbk_filter_key,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_field_mandatory_by_key'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
