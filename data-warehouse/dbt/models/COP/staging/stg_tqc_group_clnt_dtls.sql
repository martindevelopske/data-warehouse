-- source: COP.tq_crm.tqc_group_clnt_dtls  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'GRPD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'GRPD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'grpd_code')) AS grpd_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GRPD_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'GRPD_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'grpd_clnt_code')) AS grpd_clnt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GRPD_GRP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'GRPD_GRP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'grpd_grp_code')) AS grpd_grp_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_group_clnt_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
