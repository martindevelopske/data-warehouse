-- source: GIB.tq_gis.gin_grp_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grp_code')  AS grp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grp_ipu_code') AS grp_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grp_desc') AS grp_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grp_no_emp') AS grp_no_emp,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grp_annual_earnings') AS grp_annual_earnings,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grp_qr_code') AS grp_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grp_qsr_code') AS grp_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_grp_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
