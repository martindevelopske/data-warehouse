-- source: GIB.tq_gis.gin_claims_os  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'os_claim') AS os_claim,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'os_os')     AS os_os,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'os_rev')    AS os_rev,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'os_paymt')  AS os_paymt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_claims_os'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
