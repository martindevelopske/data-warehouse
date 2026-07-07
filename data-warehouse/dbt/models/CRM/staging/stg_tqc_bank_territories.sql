-- source: CRM.tq_crm.tqc_bank_territories  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnkt_code') AS bnkt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bnkt_territory_name') AS bnkt_territory_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bnkt_sht_desc') AS bnkt_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnkt_bnk_code') AS bnkt_bnk_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_bank_territories'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
