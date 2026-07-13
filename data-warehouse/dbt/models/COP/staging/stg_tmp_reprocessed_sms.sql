-- source: COP.tq_crm.tmp_reprocessed_sms  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPS_POL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RPS_POL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rps_pol_code')) AS rps_pol_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tmp_reprocessed_sms'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
