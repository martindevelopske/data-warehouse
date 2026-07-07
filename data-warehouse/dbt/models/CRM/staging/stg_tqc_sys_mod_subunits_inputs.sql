-- source: CRM.tq_crm.tqc_sys_mod_subunits_inputs  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsmsi_code') AS tsmsi_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsmsi_tsmsd_code') AS tsmsi_tsmsd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsmsi_value') AS tsmsi_value,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsmsi_mode_code') AS tsmsi_mode_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsmsi_row') AS tsmsi_row,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsmsi_column') AS tsmsi_column,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_sys_mod_subunits_inputs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
