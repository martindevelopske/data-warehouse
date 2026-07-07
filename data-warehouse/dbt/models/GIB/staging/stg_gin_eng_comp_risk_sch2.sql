-- source: GIB.tq_gis.gin_eng_comp_risk_sch2  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ecs_code')  AS ecs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ecs_ipu_code') AS ecs_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ecs_limit_desc') AS ecs_limit_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ecs_limt_amt') AS ecs_limt_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ecs_itemno') AS ecs_itemno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ecs_qr_code') AS ecs_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ecs_qsr_code') AS ecs_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_eng_comp_risk_sch2'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
