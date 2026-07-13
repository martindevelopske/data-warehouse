-- source: COP.tq_crm.tqc_required_docs  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RQD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RQD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rqd_code')) AS rqd_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RQD_SPT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RQD_SPT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rqd_spt_code')) AS rqd_spt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RQD_SPTA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RQD_SPTA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rqd_spta_code')) AS rqd_spta_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RQD_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RQD_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rqd_sys_code')) AS rqd_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RQC_RDOC_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RQC_RDOC_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rqc_rdoc_id')) AS rqc_rdoc_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_required_docs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
