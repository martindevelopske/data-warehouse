-- source: GIB.tq_gis.gin_ear_risk_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gear_code') AS gear_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gear_ipu_code') AS gear_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gear_risk') AS gear_risk,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gear_limits_indemnity') AS gear_limits_indemnity,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gear_deductibles') AS gear_deductibles,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gear_deductibles_yn') AS gear_deductibles_yn,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gear_itemno') AS gear_itemno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gear_qr_code') AS gear_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gear_qsr_code') AS gear_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ear_risk_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
