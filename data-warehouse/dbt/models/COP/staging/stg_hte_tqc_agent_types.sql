-- source: COP.tq_crm.hte_tqc_agent_types  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNTY_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AGNTY_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnty_code')) AS agnty_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNTY_TYPE_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNTY_TYPE_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnty_type_sht_desc')) AS agnty_type_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_agent_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
