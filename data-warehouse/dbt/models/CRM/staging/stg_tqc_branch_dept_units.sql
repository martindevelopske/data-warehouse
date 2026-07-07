-- source: CRM.tq_crm.tqc_branch_dept_units  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bdu_code')  AS bdu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bdu_bdep_code') AS bdu_bdep_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bdu_sht_desc') AS bdu_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bdu_name') AS bdu_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bdu_supervisor') AS bdu_supervisor,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bdu_status') AS bdu_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_branch_dept_units'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
