-- source: COP.tq_crm.tqc_print_servers  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SERV_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SERV_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'serv_code')) AS serv_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SERV_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SERV_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'serv_name')) AS serv_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SERV_FILTER'), JSONExtractString(if(op = 'd', before_data, after_data), 'SERV_FILTER'), JSONExtractString(if(op = 'd', before_data, after_data), 'serv_filter')) AS serv_filter,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SERV_URI'), JSONExtractString(if(op = 'd', before_data, after_data), 'SERV_URI'), JSONExtractString(if(op = 'd', before_data, after_data), 'serv_uri')) AS serv_uri,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SERV_FILTER_COMMAND'), JSONExtractString(if(op = 'd', before_data, after_data), 'SERV_FILTER_COMMAND'), JSONExtractString(if(op = 'd', before_data, after_data), 'serv_filter_command')) AS serv_filter_command,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SERV_SEC_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SERV_SEC_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'serv_sec_username')) AS serv_sec_username,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SERV_SEC_PASSWORD'), JSONExtractString(if(op = 'd', before_data, after_data), 'SERV_SEC_PASSWORD'), JSONExtractString(if(op = 'd', before_data, after_data), 'serv_sec_password')) AS serv_sec_password,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SERV_SEC_AUTH_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SERV_SEC_AUTH_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'serv_sec_auth_type')) AS serv_sec_auth_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SERV_SEC_ENCRPT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SERV_SEC_ENCRPT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'serv_sec_encrpt_type')) AS serv_sec_encrpt_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SERV_PROXY_HOST'), JSONExtractString(if(op = 'd', before_data, after_data), 'SERV_PROXY_HOST'), JSONExtractString(if(op = 'd', before_data, after_data), 'serv_proxy_host')) AS serv_proxy_host,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SERV_PROXY_PORT'), JSONExtractString(if(op = 'd', before_data, after_data), 'SERV_PROXY_PORT'), JSONExtractString(if(op = 'd', before_data, after_data), 'serv_proxy_port')) AS serv_proxy_port,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SERV_PROXY_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SERV_PROXY_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'serv_proxy_username')) AS serv_proxy_username,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SERV_PROXY_PASWORD'), JSONExtractString(if(op = 'd', before_data, after_data), 'SERV_PROXY_PASWORD'), JSONExtractString(if(op = 'd', before_data, after_data), 'serv_proxy_pasword')) AS serv_proxy_pasword,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SERV_PROXY_AUTHEN_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SERV_PROXY_AUTHEN_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'serv_proxy_authen_type')) AS serv_proxy_authen_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_print_servers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
