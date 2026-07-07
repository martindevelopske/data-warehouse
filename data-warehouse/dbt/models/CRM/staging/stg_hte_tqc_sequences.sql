-- source: CRM.tq_crm.hte_tqc_sequences  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'created_date') AS created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'modified_date') AS modified_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tseq_code') AS tseq_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'created_by') AS created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'modified_by') AS modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tseq_brn') AS tseq_brn,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tseq_clnt_type') AS tseq_clnt_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tseq_next_no') AS tseq_next_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tseq_no_type') AS tseq_no_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tseq_org_code') AS tseq_org_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tseq_type') AS tseq_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tseq_uwyr') AS tseq_uwyr,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_tqc_sequences'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
