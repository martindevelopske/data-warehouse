-- source: GIB.tq_gis.gin_ins_quot_risks  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insqr_code') AS insqr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insqr_insqp_code') AS insqr_insqp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insqr_qr_code') AS insqr_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insqr_quot_code') AS insqr_quot_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insqr_bind_code') AS insqr_bind_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insqr_premium') AS insqr_premium,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insqr_commission') AS insqr_commission,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insqr_value') AS insqr_value,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insqr_com_rate') AS insqr_com_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'insqr_min_premium_used') AS insqr_min_premium_used,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insqr_fp')  AS insqr_fp,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insqr_annual_prem') AS insqr_annual_prem,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ins_quot_risks'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
