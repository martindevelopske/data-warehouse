-- source: CRM.tq_crm.tqc_entity_cr12_dtls  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cr12_entity_code') AS cr12_entity_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_entity_cert_ref_no') AS cr12_entity_cert_ref_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_entity_cert_reg_yr') AS cr12_entity_cert_reg_yr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_entity_cert_name') AS cr12_entity_cert_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_entity_address') AS cr12_entity_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_entity_category') AS cr12_entity_category,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cr12_entity_wlth_code') AS cr12_entity_wlth_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_entity_created_by') AS cr12_entity_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_entity_created_date') AS cr12_entity_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_entity_modified_by') AS cr12_entity_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_entity_modified_date') AS cr12_entity_modified_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_entity_cr12_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
