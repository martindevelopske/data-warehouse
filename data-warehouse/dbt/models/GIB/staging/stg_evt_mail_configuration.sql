-- source: GIB.tq_gis.evt_mail_configuration  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'current_selection') AS current_selection,
  JSONExtractString(if(op = 'd', before_data, after_data), 'smtp_user') AS smtp_user,
  JSONExtractString(if(op = 'd', before_data, after_data), 'smtp_server') AS smtp_server,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mapi_user') AS mapi_user,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mapi_password') AS mapi_password,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'evt_mail_configuration'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
