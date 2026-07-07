-- source: GIB.tq_gis.gin_claim_disability_scale  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clds_code') AS clds_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clds_cmb_claim_no') AS clds_cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clds_pds_code') AS clds_pds_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clds_clmt_code') AS clds_clmt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clds_pct')  AS clds_pct,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_claim_disability_scale'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
