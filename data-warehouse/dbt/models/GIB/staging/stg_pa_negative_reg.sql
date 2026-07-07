-- source: GIB.tq_gis.pa_negative_reg  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyno') AS policyno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'endosno')  AS endosno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'batchno')   AS batchno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prevbatchno') AS prevbatchno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'accountno') AS accountno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'uwyear')    AS uwyear,
  JSONExtractString(if(op = 'd', before_data, after_data), 'transactiondate') AS transactiondate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trantype') AS trantype,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'amnt')      AS amnt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'done')     AS done,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'pa_negative_reg'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
