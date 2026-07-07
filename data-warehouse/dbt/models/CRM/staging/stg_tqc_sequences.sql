-- source: CRM.tq_crm.tqc_sequences  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tseq_code') AS tseq_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tseq_type') AS tseq_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tseq_no_type') AS tseq_no_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tseq_brn')  AS tseq_brn,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tseq_uwyr') AS tseq_uwyr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tseq_next_no') AS tseq_next_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tseq_clnt_type') AS tseq_clnt_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tseq_org_code') AS tseq_org_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tseq_modified_by') AS tseq_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tseq_modified_date') AS tseq_modified_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tseq_created_date') AS tseq_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tseq_created_by') AS tseq_created_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_sequences'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
