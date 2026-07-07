-- source: GIB.tq_gis.gin_imported_debits  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'imt_code')  AS imt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'imt_risk_note') AS imt_risk_note,
  JSONExtractString(if(op = 'd', before_data, after_data), 'imt_policy_no') AS imt_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'imt_insured_name') AS imt_insured_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'imt_allocation_amount') AS imt_allocation_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'imt_work_fileno') AS imt_work_fileno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'imt_exceptions') AS imt_exceptions,
  JSONExtractString(if(op = 'd', before_data, after_data), 'imt_transferred') AS imt_transferred,
  JSONExtractString(if(op = 'd', before_data, after_data), 'imt_validated') AS imt_validated,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'imd_mtran_tran_no') AS imd_mtran_tran_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'imt_pol_risk_note') AS imt_pol_risk_note,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'imt_agent_code') AS imt_agent_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'imt_mtran_ref_no') AS imt_mtran_ref_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_imported_debits'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
