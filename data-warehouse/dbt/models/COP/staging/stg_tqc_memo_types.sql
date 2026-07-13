-- source: COP.tq_crm.tqc_memo_types  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'MTYP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MTYP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtyp_code')) AS mtyp_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MTYP_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MTYP_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtyp_sys_code')) AS mtyp_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MTYP_MEMO_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'MTYP_MEMO_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'mtyp_memo_type')) AS mtyp_memo_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MTYP_APPL_LVL'), JSONExtractString(if(op = 'd', before_data, after_data), 'MTYP_APPL_LVL'), JSONExtractString(if(op = 'd', before_data, after_data), 'mtyp_appl_lvl')) AS mtyp_appl_lvl,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MTYP_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'MTYP_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'mtyp_status')) AS mtyp_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MTYP_SUB_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'MTYP_SUB_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'mtyp_sub_code')) AS mtyp_sub_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MTYP_SAA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MTYP_SAA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtyp_saa_code')) AS mtyp_saa_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MTYP_MEMO_SEQ_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'MTYP_MEMO_SEQ_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'mtyp_memo_seq_type')) AS mtyp_memo_seq_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_memo_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
