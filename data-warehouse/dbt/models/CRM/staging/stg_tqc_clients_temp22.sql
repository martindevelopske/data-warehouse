-- source: CRM.tq_crm.tqc_clients_temp22  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'name')     AS name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clientid')  AS clientid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'id')        AS id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_clients_temp22'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
