-- source: GIB.tq_gis.gin_quick_buildings_dp_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bds_code')  AS bds_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bds_qqtn_code') AS bds_qqtn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bds_situate') AS bds_situate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bds_constructed_of') AS bds_constructed_of,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bds_tot_si') AS bds_tot_si,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bds_itemno') AS bds_itemno,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_quick_buildings_dp_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
