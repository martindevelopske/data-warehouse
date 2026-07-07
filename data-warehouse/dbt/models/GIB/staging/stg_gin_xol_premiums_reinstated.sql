-- source: GIB.tq_gis.gin_xol_premiums_reinstated  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpr_code')  AS xpr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpr_xols_code') AS xpr_xols_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xpr_claim_no') AS xpr_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xpr_xol_reinstated') AS xpr_xol_reinstated,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpr_xp_code') AS xpr_xp_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_xol_premiums_reinstated'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
