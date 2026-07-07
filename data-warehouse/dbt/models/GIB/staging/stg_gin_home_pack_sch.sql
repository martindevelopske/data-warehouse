-- source: GIB.tq_gis.gin_home_pack_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hpsc_code') AS hpsc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hpsc_benefit') AS hpsc_benefit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hpsc_constructed_of') AS hpsc_constructed_of,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hpsc_limit') AS hpsc_limit,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_home_pack_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
