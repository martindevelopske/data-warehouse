-- source: GIB.tq_gis.geminiabindermotorrisks  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyno') AS policyno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tqpolicyno') AS tqpolicyno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'subclasscode') AS subclasscode,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insured')   AS insured,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'txnno')     AS txnno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'covertype') AS covertype,
  JSONExtractString(if(op = 'd', before_data, after_data), 'riskid')   AS riskid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'coverfrom') AS coverfrom,
  JSONExtractString(if(op = 'd', before_data, after_data), 'coverto')  AS coverto,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'suminsured') AS suminsured,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'maxexposure') AS maxexposure,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grossprem') AS grossprem,
  JSONExtractString(if(op = 'd', before_data, after_data), 'make')     AS make,
  JSONExtractString(if(op = 'd', before_data, after_data), 'modelno')  AS modelno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bodytype') AS bodytype,
  JSONExtractString(if(op = 'd', before_data, after_data), 'engno')    AS engno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'chassisno') AS chassisno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'logno')    AS logno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'yom')       AS yom,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cubiccap')  AS cubiccap,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fueltype') AS fueltype,
  JSONExtractString(if(op = 'd', before_data, after_data), 'colour')   AS colour,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'seatcap')   AS seatcap,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loaded')   AS loaded,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'code')      AS code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipucode')   AS ipucode,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'polbatchno') AS polbatchno,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'geminiabindermotorrisks'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
