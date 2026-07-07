-- source: CRM.tq_crm.tqc_dd_failed_remarks  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dfr_code')  AS dfr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dfr_failed_remark') AS dfr_failed_remark,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dfr_appl_level') AS dfr_appl_level,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_dd_failed_remarks'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
