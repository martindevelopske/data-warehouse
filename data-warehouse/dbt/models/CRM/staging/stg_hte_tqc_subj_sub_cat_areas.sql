-- source: CRM.tq_crm.hte_tqc_subj_sub_cat_areas  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssca_area_code') AS ssca_area_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssca_area_ssca_code') AS ssca_area_ssca_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ssca_area_name') AS ssca_area_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ssca_area_value') AS ssca_area_value,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_tqc_subj_sub_cat_areas'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
