-- source: GIB.tq_gis.gin_loss_profit_machine_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lopm_ipu_code') AS lopm_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lopm_code') AS lopm_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lopm_item_no') AS lopm_item_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lopm_qty') AS lopm_qty,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lopm_desc') AS lopm_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lopm_yr_manafucture') AS lopm_yr_manafucture,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lopm_indemnity') AS lopm_indemnity,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lopm_importance') AS lopm_importance,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lopm_spares_replc_period') AS lopm_spares_replc_period,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lopm_qr_code') AS lopm_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lopm_qsr_code') AS lopm_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_loss_profit_machine_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
