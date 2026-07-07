-- source: CRM.tq_crm.load_clients  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'shortname') AS shortname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clientname') AS clientname,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oldcode')   AS oldcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'box')      AS box,
  JSONExtractString(if(op = 'd', before_data, after_data), 'town')     AS town,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loaded')   AS loaded,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agn_code')  AS agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'idnumber') AS idnumber,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'load_clients'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
