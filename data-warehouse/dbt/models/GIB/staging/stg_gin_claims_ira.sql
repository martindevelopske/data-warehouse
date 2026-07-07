-- source: GIB.tq_gis.gin_claims_ira  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'ira_claim') AS ira_claim,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ira_os')    AS ira_os,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ira_rev')   AS ira_rev,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ira_paymt') AS ira_paymt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_claims_ira'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
