-- source: COP.tq_crm.tqc_branch_dept_units  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'BDU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BDU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bdu_code')) AS bdu_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BDU_BDEP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BDU_BDEP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bdu_bdep_code')) AS bdu_bdep_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BDU_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'BDU_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'bdu_sht_desc')) AS bdu_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BDU_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'BDU_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'bdu_name')) AS bdu_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BDU_SUPERVISOR'), JSONExtractString(if(op = 'd', before_data, after_data), 'BDU_SUPERVISOR'), JSONExtractString(if(op = 'd', before_data, after_data), 'bdu_supervisor')) AS bdu_supervisor,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BDU_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'BDU_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'bdu_status')) AS bdu_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_branch_dept_units'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
