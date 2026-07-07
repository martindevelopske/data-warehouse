-- source: GIB.tq_gis.gin_prem_rates_params  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'prprm_code') AS prprm_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prprm_desc') AS prprm_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_prem_rates_params'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
