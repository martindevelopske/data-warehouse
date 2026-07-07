-- source: CRM.tq_crm.tqc_memo_types  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtyp_code') AS mtyp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtyp_sys_code') AS mtyp_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtyp_memo_type') AS mtyp_memo_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtyp_appl_lvl') AS mtyp_appl_lvl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtyp_status') AS mtyp_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtyp_sub_code') AS mtyp_sub_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtyp_saa_code') AS mtyp_saa_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtyp_memo_seq_type') AS mtyp_memo_seq_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_memo_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
