-- source: CRM.tq_crm.tqc_agnt_created_clnts  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agntcc_prp_code') AS agntcc_prp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agntcc_agn_code') AS agntcc_agn_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_agnt_created_clnts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
