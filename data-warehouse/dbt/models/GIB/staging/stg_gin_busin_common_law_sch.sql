-- source: GIB.tq_gis.gin_busin_common_law_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bcl_code')  AS bcl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bcl_ipu_code') AS bcl_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bcl_emp_desc') AS bcl_emp_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bcl_estm_no_emp') AS bcl_estm_no_emp,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bcl_annl_wages') AS bcl_annl_wages,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bcl_itemno') AS bcl_itemno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bcl_qr_code') AS bcl_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bcl_qsr_code') AS bcl_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_busin_common_law_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
