-- source: GIB.tq_gis.gin_indar_deductable_b_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'debs_code') AS debs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'debs_ipu_code') AS debs_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'debs_deductible') AS debs_deductible,
  JSONExtractString(if(op = 'd', before_data, after_data), 'debs_indemnity_prd') AS debs_indemnity_prd,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'debs_qr_code') AS debs_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'debs_qsr_code') AS debs_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_indar_deductable_b_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
