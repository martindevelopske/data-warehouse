-- source: GIB.tq_gis.gin_mtrade_intern_geog_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mig_code')  AS mig_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mig_ipu_code') AS mig_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mig_geog_limit') AS mig_geog_limit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mig_legislation') AS mig_legislation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mig_garage_capac') AS mig_garage_capac,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_mtrade_intern_geog_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
