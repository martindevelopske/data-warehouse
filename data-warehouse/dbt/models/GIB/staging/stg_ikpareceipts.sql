-- source: GIB.tq_gis.ikpareceipts  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'datereceipted') AS datereceipted,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyno') AS policyno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'nameofclient') AS nameofclient,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'amtpd')     AS amtpd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'remarks')  AS remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'comments') AS comments,
  JSONExtractString(if(op = 'd', before_data, after_data), 'done')     AS done,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'ikpareceipts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
