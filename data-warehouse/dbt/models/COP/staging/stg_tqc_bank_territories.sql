-- source: COP.tq_crm.tqc_bank_territories  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNKT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BNKT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnkt_code')) AS bnkt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNKT_TERRITORY_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNKT_TERRITORY_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'bnkt_territory_name')) AS bnkt_territory_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNKT_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNKT_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'bnkt_sht_desc')) AS bnkt_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNKT_BNK_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BNKT_BNK_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnkt_bnk_code')) AS bnkt_bnk_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_bank_territories'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
