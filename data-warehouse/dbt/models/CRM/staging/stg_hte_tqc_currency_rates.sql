-- source: CRM.tq_crm.hte_tqc_currency_rates  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crt_rate')  AS crt_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crt_base_cur_code') AS crt_base_cur_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crt_code')  AS crt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crt_created_date') AS crt_created_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crt_cur_code') AS crt_cur_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crt_date') AS crt_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crt_org_code') AS crt_org_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crt_stgcr_code') AS crt_stgcr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crt_updated_date') AS crt_updated_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crt_wef')  AS crt_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crt_wet')  AS crt_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crt_created_by') AS crt_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crt_updated_by') AS crt_updated_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_tqc_currency_rates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
