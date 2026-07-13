-- source: COP.tq_crm.tqc_serv_prv_activities  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spa_code')) AS spa_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPA_SPT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPA_SPT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spa_spt_code')) AS spa_spt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPA_SPT_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPA_SPT_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'spa_spt_sht_desc')) AS spa_spt_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPA_SPR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPA_SPR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spa_spr_code')) AS spa_spr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPA_SPR_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPA_SPR_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'spa_spr_sht_desc')) AS spa_spr_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPT_MAIN_ACT'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPT_MAIN_ACT'), JSONExtractString(if(op = 'd', before_data, after_data), 'spt_main_act')) AS spt_main_act,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPA_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPA_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'spa_desc')) AS spa_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPA_SPTA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPA_SPTA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spa_spta_code')) AS spa_spta_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPA_RESTRICT_ON_DEBIT_BALANCE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPA_RESTRICT_ON_DEBIT_BALANCE'), JSONExtractString(if(op = 'd', before_data, after_data), 'spa_restrict_on_debit_balance')) AS spa_restrict_on_debit_balance,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_serv_prv_activities'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
