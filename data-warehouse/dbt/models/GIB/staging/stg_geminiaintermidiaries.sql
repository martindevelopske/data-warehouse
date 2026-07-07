-- source: GIB.tq_gis.geminiaintermidiaries  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'accountcode') AS accountcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'accounttype') AS accounttype,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agencybroker') AS agencybroker,
  JSONExtractString(if(op = 'd', before_data, after_data), 'address1') AS address1,
  JSONExtractString(if(op = 'd', before_data, after_data), 'address2') AS address2,
  JSONExtractString(if(op = 'd', before_data, after_data), 'citytown') AS citytown,
  JSONExtractString(if(op = 'd', before_data, after_data), 'idnumber') AS idnumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'joiningdate') AS joiningdate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loaded')   AS loaded,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tranno')    AS tranno,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'geminiaintermidiaries'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
