-- source: GIB.tq_gis.gin_ins_quot_prod_taxes  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insqt_code') AS insqt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insqt_insqp_code') AS insqt_insqp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insqt_qpt_code') AS insqt_qpt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insqt_tax_amount') AS insqt_tax_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insqt_rate') AS insqt_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'insqt_rate_type') AS insqt_rate_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'insqt_rate_desc') AS insqt_rate_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ins_quot_prod_taxes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
