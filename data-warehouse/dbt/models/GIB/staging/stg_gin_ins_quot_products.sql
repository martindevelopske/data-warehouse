-- source: GIB.tq_gis.gin_ins_quot_products  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insqp_code') AS insqp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insqp_insq_code') AS insqp_insq_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insqp_quot_code') AS insqp_quot_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insqp_pro_code') AS insqp_pro_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insqp_premium') AS insqp_premium,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insqp_commission') AS insqp_commission,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insqp_fap') AS insqp_fap,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insqp_total_si') AS insqp_total_si,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insqp_qp_code') AS insqp_qp_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ins_quot_products'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
