-- source: GIB.tq_gis.gin_clm_rec_accessors  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crac_code') AS crac_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crac_spr_code') AS crac_spr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crac_clmr_code') AS crac_clmr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crac_access_amt') AS crac_access_amt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clm_rec_accessors'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
