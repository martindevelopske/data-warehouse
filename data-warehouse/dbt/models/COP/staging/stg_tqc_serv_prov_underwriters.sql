-- source: COP.tq_crm.tqc_serv_prov_underwriters  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spu_code')) AS spu_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPU_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPU_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spu_agn_code')) AS spu_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPU_AGN_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPU_AGN_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'spu_agn_name')) AS spu_agn_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPU_SPR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPU_SPR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spu_spr_code')) AS spu_spr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_serv_prov_underwriters'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
