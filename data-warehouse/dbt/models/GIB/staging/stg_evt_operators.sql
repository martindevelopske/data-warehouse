-- source: GIB.tq_gis.evt_operators  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oper_id')   AS oper_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'name')     AS name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'comments') AS comments,
  JSONExtractString(if(op = 'd', before_data, after_data), 'email_service') AS email_service,
  JSONExtractString(if(op = 'd', before_data, after_data), 'email_address') AS email_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paging_service') AS paging_service,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paging_pin') AS paging_pin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mapi_name') AS mapi_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'smtp_name') AS smtp_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paging_prefix') AS paging_prefix,
  JSONExtractString(if(op = 'd', before_data, after_data), 'email_subject') AS email_subject,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'evt_operators'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
