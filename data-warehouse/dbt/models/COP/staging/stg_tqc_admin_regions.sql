-- source: COP.tq_crm.tqc_admin_regions  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADM_REG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ADM_REG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'adm_reg_code')) AS adm_reg_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADM_REG_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'ADM_REG_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'adm_reg_sht_desc')) AS adm_reg_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADM_REG_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'ADM_REG_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'adm_reg_name')) AS adm_reg_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADM_REG_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ADM_REG_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'adm_reg_cou_code')) AS adm_reg_cou_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_admin_regions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
