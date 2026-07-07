-- source: GIB.tq_gis.gin_clm_salvage_dtls  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csdt_code') AS csdt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csdt_csd_code') AS csdt_csd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csdt_accessor_code') AS csdt_accessor_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csdt_est_amount') AS csdt_est_amount,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clm_salvage_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
