-- source: COP.tq_crm.tqc_sys_mod_subunits_inputs  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSMSI_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSMSI_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsmsi_code')) AS tsmsi_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSMSI_TSMSD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSMSI_TSMSD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsmsi_tsmsd_code')) AS tsmsi_tsmsd_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSMSI_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSMSI_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsmsi_value')) AS tsmsi_value,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSMSI_MODE_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSMSI_MODE_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsmsi_mode_code')) AS tsmsi_mode_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSMSI_ROW'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSMSI_ROW'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsmsi_row')) AS tsmsi_row,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSMSI_COLUMN'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSMSI_COLUMN'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsmsi_column')) AS tsmsi_column,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_sys_mod_subunits_inputs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
