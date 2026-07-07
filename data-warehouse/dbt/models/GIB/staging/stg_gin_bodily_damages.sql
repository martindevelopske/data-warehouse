-- source: GIB.tq_gis.gin_bodily_damages  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'bd_hospital') AS bd_hospital,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bd_hosp_add') AS bd_hosp_add,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bd_doctor') AS bd_doctor,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bd_apparent_injuries') AS bd_apparent_injuries,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bd_doctor_remarks') AS bd_doctor_remarks,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bd_reg_clmt_code') AS bd_reg_clmt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bd_cmb_claim_no') AS bd_cmb_claim_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_bodily_damages'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
