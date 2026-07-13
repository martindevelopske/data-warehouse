-- source: COP.tq_crm.tqc_bank_charges  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'BCR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BCR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bcr_code')) AS bcr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BCR_BNK_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BCR_BNK_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bcr_bnk_code')) AS bcr_bnk_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BCR_RATE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BCR_RATE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bcr_rate')) AS bcr_rate,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BCR_DATE_FROM'), JSONExtractString(if(op = 'd', before_data, after_data), 'BCR_DATE_FROM'), JSONExtractString(if(op = 'd', before_data, after_data), 'bcr_date_from')) AS bcr_date_from,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BCR_DATE_TO'), JSONExtractString(if(op = 'd', before_data, after_data), 'BCR_DATE_TO'), JSONExtractString(if(op = 'd', before_data, after_data), 'bcr_date_to')) AS bcr_date_to,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BCR_RATE_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'BCR_RATE_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'bcr_rate_type')) AS bcr_rate_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BCR_PRO_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BCR_PRO_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bcr_pro_code')) AS bcr_pro_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BCR_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BCR_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bcr_sys_code')) AS bcr_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BCR_PRO_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'BCR_PRO_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'bcr_pro_name')) AS bcr_pro_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_bank_charges'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
