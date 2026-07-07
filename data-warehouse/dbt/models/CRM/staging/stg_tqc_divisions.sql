-- source: CRM.tq_crm.tqc_divisions  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'div_code')  AS div_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'div_name') AS div_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'div_sht_desc') AS div_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'div_division_status') AS div_division_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'div_org_code') AS div_org_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'div_order') AS div_order,
  JSONExtractString(if(op = 'd', before_data, after_data), 'div_asst_director') AS div_asst_director,
  JSONExtractString(if(op = 'd', before_data, after_data), 'div_director') AS div_director,
  JSONExtractString(if(op = 'd', before_data, after_data), 'div_contact_email') AS div_contact_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'div_contact_no') AS div_contact_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'div_created_by') AS div_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'div_created_date') AS div_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'div_modified_by') AS div_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'div_modified_date') AS div_modified_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'div_default') AS div_default,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_divisions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
