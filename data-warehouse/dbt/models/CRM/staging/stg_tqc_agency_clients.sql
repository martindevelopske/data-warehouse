-- source: CRM.tq_crm.tqc_agency_clients  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnc_code') AS agnc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnc_agn_code') AS agnc_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnc_clnt_code') AS agnc_clnt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_agency_clients'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
