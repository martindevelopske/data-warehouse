-- source: GIB.tq_gis.new_pols_confirmed  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol')      AS pol,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pro')      AS pro,
  JSONExtractString(if(op = 'd', before_data, after_data), 'p1')       AS p1,
  JSONExtractString(if(op = 'd', before_data, after_data), 'p2')       AS p2,
  JSONExtractString(if(op = 'd', before_data, after_data), 'p3')       AS p3,
  JSONExtractString(if(op = 'd', before_data, after_data), 'p4')       AS p4,
  JSONExtractString(if(op = 'd', before_data, after_data), 'p5')       AS p5,
  JSONExtractString(if(op = 'd', before_data, after_data), 'p6')       AS p6,
  JSONExtractString(if(op = 'd', before_data, after_data), 'p7')       AS p7,
  JSONExtractString(if(op = 'd', before_data, after_data), 'p8')       AS p8,
  JSONExtractString(if(op = 'd', before_data, after_data), 'p9')       AS p9,
  JSONExtractString(if(op = 'd', before_data, after_data), 'p10')      AS p10,
  JSONExtractString(if(op = 'd', before_data, after_data), 'p11')      AS p11,
  JSONExtractString(if(op = 'd', before_data, after_data), 'p12')      AS p12,
  JSONExtractString(if(op = 'd', before_data, after_data), 'p13')      AS p13,
  JSONExtractString(if(op = 'd', before_data, after_data), 'p14')      AS p14,
  JSONExtractString(if(op = 'd', before_data, after_data), 'p15')      AS p15,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prp')       AS prp,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prp_sht_desc') AS prp_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'polclient') AS polclient,
  JSONExtractString(if(op = 'd', before_data, after_data), 'maxdt')    AS maxdt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'typ')       AS typ,
  JSONExtractString(if(op = 'd', before_data, after_data), 'yr')       AS yr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sno')       AS sno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prefix')   AS prefix,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bra')       AS bra,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'new_pol')   AS new_pol,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'new_pols_confirmed'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
