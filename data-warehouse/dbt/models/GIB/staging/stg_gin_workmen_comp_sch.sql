-- source: GIB.tq_gis.gin_workmen_comp_sch  topic: GIB_tq_gis_medium
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wcs_code')  AS wcs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wcs_ipu_code') AS wcs_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wcs_occupation') AS wcs_occupation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wcs_covered') AS wcs_covered,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wcs_est_no_emp') AS wcs_est_no_emp,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wcs_est_total_sal') AS wcs_est_total_sal,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wcs_itemno') AS wcs_itemno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wcs_qr_code') AS wcs_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wcs_qsr_code') AS wcs_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_medium
WHERE source_table = 'gin_workmen_comp_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
