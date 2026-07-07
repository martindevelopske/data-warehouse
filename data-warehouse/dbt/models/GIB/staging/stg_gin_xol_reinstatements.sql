-- source: GIB.tq_gis.gin_xol_reinstatements  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xr_code')   AS xr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xr_xols_code') AS xr_xols_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xr_claim_no') AS xr_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xr_xol_reinstated') AS xr_xol_reinstated,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xr_xas_code') AS xr_xas_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xr_rein_amt') AS xr_rein_amt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_xol_reinstatements'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
