-- source: COP.tq_crm.tqc_activity_participants  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'PARTICIP_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PARTICIP_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'particip_id')) AS particip_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PARTICIP_ACT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PARTICIP_ACT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'particip_act_code')) AS particip_act_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PARTICIP_AAC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PARTICIP_AAC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'particip_aac_code')) AS particip_aac_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_activity_participants'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
