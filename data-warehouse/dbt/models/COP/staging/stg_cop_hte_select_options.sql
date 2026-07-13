-- source: COP.tq_crm.hte_select_options  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SO_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SO_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'so_id')) AS so_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SO_ENABLED'), JSONExtractString(if(op = 'd', before_data, after_data), 'SO_ENABLED'), JSONExtractString(if(op = 'd', before_data, after_data), 'so_enabled')) AS so_enabled,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SO_HIDDEN'), JSONExtractString(if(op = 'd', before_data, after_data), 'SO_HIDDEN'), JSONExtractString(if(op = 'd', before_data, after_data), 'so_hidden')) AS so_hidden,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SO_SELECTED'), JSONExtractString(if(op = 'd', before_data, after_data), 'SO_SELECTED'), JSONExtractString(if(op = 'd', before_data, after_data), 'so_selected')) AS so_selected,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SO_TEXT'), JSONExtractString(if(op = 'd', before_data, after_data), 'SO_TEXT'), JSONExtractString(if(op = 'd', before_data, after_data), 'so_text')) AS so_text,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SO_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SO_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'so_value')) AS so_value,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_select_options'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
