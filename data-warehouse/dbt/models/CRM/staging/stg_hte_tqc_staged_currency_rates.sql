-- source: CRM.tq_crm.hte_tqc_staged_currency_rates  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'stgcr_base_cur_code') AS stgcr_base_cur_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'stgcr_code') AS stgcr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'stgcr_cur_code') AS stgcr_cur_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_tqc_staged_currency_rates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
