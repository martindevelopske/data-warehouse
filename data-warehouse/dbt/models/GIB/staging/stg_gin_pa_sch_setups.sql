-- source: GIB.tq_gis.gin_pa_sch_setups  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pss_code')  AS pss_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pss_scl_code') AS pss_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pss_benefit') AS pss_benefit,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_pa_sch_setups'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
