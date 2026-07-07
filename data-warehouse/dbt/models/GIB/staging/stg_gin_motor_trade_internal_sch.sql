-- source: GIB.tq_gis.gin_motor_trade_internal_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mti_code')  AS mti_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mti_ipu_code') AS mti_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mti_limit_desc') AS mti_limit_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mti_limit_amt') AS mti_limit_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mti_qr_code') AS mti_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mti_qsr_code') AS mti_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_motor_trade_internal_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
