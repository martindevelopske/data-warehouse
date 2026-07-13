-- source: COP.tq_crm.tqc_currency_publishers  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CURP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CURP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'curp_code')) AS curp_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CURP_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CURP_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'curp_usr_code')) AS curp_usr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_currency_publishers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
