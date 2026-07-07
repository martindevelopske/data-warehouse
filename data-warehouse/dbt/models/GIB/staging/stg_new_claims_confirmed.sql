-- source: GIB.tq_gis.new_claims_confirmed  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol')      AS pol,
  JSONExtractString(if(op = 'd', before_data, after_data), 'claim')    AS claim,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prexix')   AS prexix,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ty')       AS ty,
  JSONExtractString(if(op = 'd', before_data, after_data), 'yr')       AS yr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'scl')      AS scl,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bra')       AS bra,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sno')       AS sno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'new_no')    AS new_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'new')      AS new,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'new_claims_confirmed'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
