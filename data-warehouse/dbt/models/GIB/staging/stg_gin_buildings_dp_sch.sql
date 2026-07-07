-- source: GIB.tq_gis.gin_buildings_dp_sch  topic: GIB_tq_gis_medium
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bds_code')  AS bds_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bds_ipu_code') AS bds_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bds_situate') AS bds_situate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bds_constructed_of') AS bds_constructed_of,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bds_tot_si') AS bds_tot_si,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bds_itemno') AS bds_itemno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bds_qr_code') AS bds_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bds_qsr_code') AS bds_qsr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bds_section') AS bds_section,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bds_hpds_code') AS bds_hpds_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_medium
WHERE source_table = 'gin_buildings_dp_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
