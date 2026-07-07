-- source: GIB.tq_gis.gin_busin_wca_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bwsc_code') AS bwsc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bwsc_ipu_code') AS bwsc_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bwsc_emp_desc') AS bwsc_emp_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bwsc_estm_no_emp') AS bwsc_estm_no_emp,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bwsc_annl_wages') AS bwsc_annl_wages,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bwsc_itemno') AS bwsc_itemno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bwsc_qr_code') AS bwsc_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bwsc_qsr_code') AS bwsc_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_busin_wca_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
