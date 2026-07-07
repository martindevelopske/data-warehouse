-- source: CRM.tq_crm.tqc_clients_tracking  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clntt_code') AS clntt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntt_updated_fields') AS clntt_updated_fields,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntt_prev_values') AS clntt_prev_values,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntt_updated_values') AS clntt_updated_values,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntt_date_updated') AS clntt_date_updated,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntt_updated_by') AS clntt_updated_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clntt_clnt_code') AS clntt_clnt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_clients_tracking'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
