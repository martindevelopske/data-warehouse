-- source: GIB.tq_gis.gin_buildings_dp_sch_xtra  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bdsx_code') AS bdsx_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bdsx_bds_code') AS bdsx_bds_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bdsx_ipu_code') AS bdsx_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bdsx_tot_si') AS bdsx_tot_si,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bdsx_desc') AS bdsx_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_buildings_dp_sch_xtra'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
