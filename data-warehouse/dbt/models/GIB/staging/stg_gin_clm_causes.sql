-- source: GIB.tq_gis.gin_clm_causes  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clmc_code') AS clmc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clmc_desc') AS clmc_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clmc_cla_code') AS clmc_cla_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clmc_cas_code') AS clmc_cas_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clmc_cas_sht_desc') AS clmc_cas_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clm_causes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
