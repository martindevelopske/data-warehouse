-- source: CRM.tq_crm.tqc_system_sms  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'tss_desc') AS tss_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tss_url')  AS tss_url,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tss_username') AS tss_username,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tss_password') AS tss_password,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tss_source') AS tss_source,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tss_code')  AS tss_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tss_default') AS tss_default,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tss_connectorrule') AS tss_connectorrule,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tss_proxy_url') AS tss_proxy_url,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tss_proxy_app') AS tss_proxy_app,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tss_harshed_no') AS tss_harshed_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_system_sms'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
