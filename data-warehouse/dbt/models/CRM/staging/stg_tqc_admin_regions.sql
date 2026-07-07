-- source: CRM.tq_crm.tqc_admin_regions  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'adm_reg_code') AS adm_reg_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'adm_reg_sht_desc') AS adm_reg_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'adm_reg_name') AS adm_reg_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'adm_reg_cou_code') AS adm_reg_cou_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_admin_regions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
