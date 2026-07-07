-- source: GIB.tq_gis.gin_building_sch_dtls  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bds_code')  AS bds_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bds_qqtn_code') AS bds_qqtn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bds_property_loc') AS bds_property_loc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bds_walling_mtl') AS bds_walling_mtl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bds_roofing_mtl') AS bds_roofing_mtl,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bds_vof_hse_contents') AS bds_vof_hse_contents,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bds_all_rsk_in_cntry') AS bds_all_rsk_in_cntry,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bds_all_rsk_out_cntry') AS bds_all_rsk_out_cntry,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bds_tot_si') AS bds_tot_si,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bds_itemno') AS bds_itemno,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_building_sch_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
