-- source: GIB.tq_gis.gin_mach_break_props  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'mabp_mach_foundt') AS mabp_mach_foundt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mabp_special_perils') AS mabp_special_perils,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mabp_ipp_code') AS mabp_ipp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mabp_ipu_code') AS mabp_ipu_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_mach_break_props'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
