-- source: CRM.tq_crm.tqc_client_contacts  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clco_code') AS clco_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clco_clnt_code') AS clco_clnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clco_name') AS clco_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clco_postal_addrs') AS clco_postal_addrs,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clco_physical_addrs') AS clco_physical_addrs,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clco_sec_code') AS clco_sec_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clco_wef') AS clco_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clco_wet') AS clco_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clco_clt_code') AS clco_clt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clco_cnct_phone') AS clco_cnct_phone,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clco_cnct_email') AS clco_cnct_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clco_id_number') AS clco_id_number,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_client_contacts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
