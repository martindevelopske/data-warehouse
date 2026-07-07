-- source: CRM.tq_crm.hte_tqc_organization_groups  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grp_code')  AS grp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grp_cou_code') AS grp_cou_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grp_created_date') AS grp_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grp_modified_date') AS grp_modified_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grp_created_by') AS grp_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grp_license') AS grp_license,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grp_modified_by') AS grp_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grp_name') AS grp_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grp_pin_no') AS grp_pin_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grp_reg_no') AS grp_reg_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grp_sht_desc') AS grp_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grp_vat_number') AS grp_vat_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'org_logo4') AS org_logo4,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_tqc_organization_groups'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
