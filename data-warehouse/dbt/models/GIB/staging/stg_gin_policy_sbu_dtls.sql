-- source: GIB.tq_gis.gin_policy_sbu_dtls  topic: GIB_tq_gis_high
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdl_code')  AS pdl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdl_pol_batch_no') AS pdl_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdl_unit_code') AS pdl_unit_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdl_location_code') AS pdl_location_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdl_prepared_date') AS pdl_prepared_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdl_prepared_by') AS pdl_prepared_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_high
WHERE source_table = 'gin_policy_sbu_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
