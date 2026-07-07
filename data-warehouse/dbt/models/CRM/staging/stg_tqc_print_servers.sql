-- source: CRM.tq_crm.tqc_print_servers  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'serv_code') AS serv_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'serv_name') AS serv_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'serv_filter') AS serv_filter,
  JSONExtractString(if(op = 'd', before_data, after_data), 'serv_uri') AS serv_uri,
  JSONExtractString(if(op = 'd', before_data, after_data), 'serv_filter_command') AS serv_filter_command,
  JSONExtractString(if(op = 'd', before_data, after_data), 'serv_sec_username') AS serv_sec_username,
  JSONExtractString(if(op = 'd', before_data, after_data), 'serv_sec_password') AS serv_sec_password,
  JSONExtractString(if(op = 'd', before_data, after_data), 'serv_sec_auth_type') AS serv_sec_auth_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'serv_sec_encrpt_type') AS serv_sec_encrpt_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'serv_proxy_host') AS serv_proxy_host,
  JSONExtractString(if(op = 'd', before_data, after_data), 'serv_proxy_port') AS serv_proxy_port,
  JSONExtractString(if(op = 'd', before_data, after_data), 'serv_proxy_username') AS serv_proxy_username,
  JSONExtractString(if(op = 'd', before_data, after_data), 'serv_proxy_pasword') AS serv_proxy_pasword,
  JSONExtractString(if(op = 'd', before_data, after_data), 'serv_proxy_authen_type') AS serv_proxy_authen_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_print_servers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
