-- source: CRM.tq_crm.tqc_sys_mod_subunits_details  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsmsd_code') AS tsmsd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsmsd_tsms_code') AS tsmsd_tsms_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsmsd_name') AS tsmsd_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsmsd_prompt') AS tsmsd_prompt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsmsd_type') AS tsmsd_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsmsd_order') AS tsmsd_order,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsmsd_parent') AS tsmsd_parent,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsmsd_more_dtls_appl') AS tsmsd_more_dtls_appl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsmsd_more_dtls') AS tsmsd_more_dtls,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsmsd_root') AS tsmsd_root,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsmsd_more_dtls_required') AS tsmsd_more_dtls_required,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsmsd_tmsc_code') AS tsmsd_tmsc_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_sys_mod_subunits_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
