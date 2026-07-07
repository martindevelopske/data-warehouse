-- source: CRM.tq_crm.tqc_sys_process_reports  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprr_code') AS sprr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprr_rpt_code') AS sprr_rpt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprr_sprc_code') AS sprr_sprc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sprr_desc') AS sprr_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sprr_type') AS sprr_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprr_sdt_code') AS sprr_sdt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_sys_process_reports'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
