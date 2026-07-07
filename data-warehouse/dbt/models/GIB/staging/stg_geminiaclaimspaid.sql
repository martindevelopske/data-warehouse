-- source: GIB.tq_gis.geminiaclaimspaid  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'trnctnno') AS trnctnno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trnctndate') AS trnctndate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'transtype') AS transtype,
  JSONExtractString(if(op = 'd', before_data, after_data), 'drcr')     AS drcr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'claimno')  AS claimno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'payeename') AS payeename,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'perilcode') AS perilcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'perildesc') AS perildesc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grossamount') AS grossamount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mandatory') AS mandatory,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'quotari')   AS quotari,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'surp1')     AS surp1,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'surp2')     AS surp2,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fac')       AS fac,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xol')       AS xol,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ownri')     AS ownri,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'totalri')   AS totalri,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'code')      AS code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loaded')   AS loaded,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'geminiaclaimspaid'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
