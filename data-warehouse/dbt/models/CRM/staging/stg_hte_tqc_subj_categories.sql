-- source: CRM.tq_crm.hte_tqc_subj_categories  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sca_code')  AS sca_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sca_subj_area') AS sca_subj_area,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sca_desc') AS sca_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sca_name') AS sca_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_tqc_subj_categories'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
