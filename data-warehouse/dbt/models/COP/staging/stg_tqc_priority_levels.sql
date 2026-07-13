-- source: COP.tq_crm.tqc_priority_levels  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'PRL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PRL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'prl_code')) AS prl_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PRL_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'PRL_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'prl_description')) AS prl_description,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PRL_SHT_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'PRL_SHT_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'prl_sht_description')) AS prl_sht_description,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_priority_levels'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
