-- source: CRM.tq_crm.fms_bank_slip_rpts  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bsr_no')    AS bsr_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bsr_desc') AS bsr_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bsr_rpt_code') AS bsr_rpt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'fms_bank_slip_rpts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
