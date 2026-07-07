-- source: GIB.tq_gis.claims_cleaned  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'vchno')    AS vchno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'paidamt')   AS paidamt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'claims_cleaned'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
