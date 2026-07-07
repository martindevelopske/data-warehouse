-- source: GIB.tq_gis.gin_peril_attach_fail  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpaf_claim_no') AS gpaf_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpaf_error') AS gpaf_error,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_peril_attach_fail'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
