-- source: CRM.tq_crm.tqc_subj_sub_categories  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssca_code') AS ssca_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ssca_desc') AS ssca_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ssca_name') AS ssca_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ssca_value') AS ssca_value,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssca_sca_code') AS ssca_sca_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_subj_sub_categories'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
