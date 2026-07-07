-- source: GIB.tq_gis.gin_home_pack_dp_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hpds_code') AS hpds_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hpds_ipu_code') AS hpds_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hpds_section') AS hpds_section,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hpds_applicable') AS hpds_applicable,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_home_pack_dp_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
