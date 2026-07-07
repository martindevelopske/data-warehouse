-- source: GIB.tq_gis.geminiaclaims  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'oldclaimno') AS oldclaimno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tqclaimno') AS tqclaimno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tqpolicyno') AS tqpolicyno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'client')   AS client,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'classcode') AS classcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lossdate') AS lossdate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'notificationdate') AS notificationdate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'txndate')  AS txndate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'causecode') AS causecode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'causedescription') AS causedescription,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lossdesc') AS lossdesc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'uwyear')    AS uwyear,
  JSONExtractString(if(op = 'd', before_data, after_data), 'currsymbl') AS currsymbl,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'currate')   AS currate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'propertyid') AS propertyid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'os')        AS os,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'paid')      AS paid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'salvage')   AS salvage,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'recoveries') AS recoveries,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'retention') AS retention,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'man')       AS man,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'quota')     AS quota,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'surplus1')  AS surplus1,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'surplus2')  AS surplus2,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'facul')     AS facul,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xol')       AS xol,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolamt')    AS xolamt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'facob')     AS facob,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'totri')     AS totri,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loaded')   AS loaded,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'geminiaclaims'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
