-- source: GIB.tq_gis.gin_claim_peril_cleanup_errors  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'cppp_clm_no') AS cppp_clm_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cppp_per_sht_desc') AS cppp_per_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cppp_old_per_code') AS cppp_old_per_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cppp_new_per_code') AS cppp_new_per_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cppp_error') AS cppp_error,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_claim_peril_cleanup_errors'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
