-- source: COP.tq_crm.tqc_agnt_created_clnts  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNTCC_PRP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AGNTCC_PRP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'agntcc_prp_code')) AS agntcc_prp_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNTCC_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AGNTCC_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'agntcc_agn_code')) AS agntcc_agn_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_agnt_created_clnts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
