-- source: GIB.tq_gis.gin_car_risk_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csr_ipu_code') AS csr_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csr_risk') AS csr_risk,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csr_limits_indemnity') AS csr_limits_indemnity,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csr_deductibles') AS csr_deductibles,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_car_risk_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
