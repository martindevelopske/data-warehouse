-- source: COP.tq_crm.tqc_rating_organizations  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rorg_code')) AS rorg_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RORG_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'RORG_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'rorg_desc')) AS rorg_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RORG_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'RORG_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'rorg_sht_desc')) AS rorg_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RORG_CONTRACT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'RORG_CONTRACT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'rorg_contract_type')) AS rorg_contract_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_rating_organizations'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
