-- source: COP.tq_crm.tqc_direct_debit_sub_batch_dtls  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'DDSB_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DDSB_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ddsb_code')) AS ddsb_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DDSB_DDH_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'DDSB_DDH_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ddsb_ddh_code')) AS ddsb_ddh_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DDSB_DDD_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'DDSB_DDD_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ddsb_ddd_code')) AS ddsb_ddd_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DDSB_DSB_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'DDSB_DSB_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ddsb_dsb_code')) AS ddsb_dsb_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_direct_debit_sub_batch_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
