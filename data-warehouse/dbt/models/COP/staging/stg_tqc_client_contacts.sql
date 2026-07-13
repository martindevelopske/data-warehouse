-- source: COP.tq_crm.tqc_client_contacts  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLCO_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CLCO_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'clco_code')) AS clco_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLCO_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CLCO_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'clco_clnt_code')) AS clco_clnt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLCO_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLCO_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'clco_name')) AS clco_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLCO_POSTAL_ADDRS'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLCO_POSTAL_ADDRS'), JSONExtractString(if(op = 'd', before_data, after_data), 'clco_postal_addrs')) AS clco_postal_addrs,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLCO_PHYSICAL_ADDRS'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLCO_PHYSICAL_ADDRS'), JSONExtractString(if(op = 'd', before_data, after_data), 'clco_physical_addrs')) AS clco_physical_addrs,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLCO_SEC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CLCO_SEC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'clco_sec_code')) AS clco_sec_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLCO_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLCO_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'clco_wef')) AS clco_wef,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLCO_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLCO_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'clco_wet')) AS clco_wet,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLCO_CLT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CLCO_CLT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'clco_clt_code')) AS clco_clt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLCO_CNCT_PHONE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLCO_CNCT_PHONE'), JSONExtractString(if(op = 'd', before_data, after_data), 'clco_cnct_phone')) AS clco_cnct_phone,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLCO_CNCT_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLCO_CNCT_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'clco_cnct_email')) AS clco_cnct_email,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLCO_ID_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLCO_ID_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'clco_id_number')) AS clco_id_number,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_client_contacts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
