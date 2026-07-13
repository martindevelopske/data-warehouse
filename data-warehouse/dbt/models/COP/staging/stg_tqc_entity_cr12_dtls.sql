-- source: COP.tq_crm.tqc_entity_cr12_dtls  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CR12_ENTITY_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CR12_ENTITY_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cr12_entity_code')) AS cr12_entity_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CR12_ENTITY_CERT_REF_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'CR12_ENTITY_CERT_REF_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_entity_cert_ref_no')) AS cr12_entity_cert_ref_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CR12_ENTITY_CERT_REG_YR'), JSONExtractString(if(op = 'd', before_data, after_data), 'CR12_ENTITY_CERT_REG_YR'), JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_entity_cert_reg_yr')) AS cr12_entity_cert_reg_yr,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CR12_ENTITY_CERT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'CR12_ENTITY_CERT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_entity_cert_name')) AS cr12_entity_cert_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CR12_ENTITY_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'CR12_ENTITY_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_entity_address')) AS cr12_entity_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CR12_ENTITY_CATEGORY'), JSONExtractString(if(op = 'd', before_data, after_data), 'CR12_ENTITY_CATEGORY'), JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_entity_category')) AS cr12_entity_category,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CR12_ENTITY_WLTH_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CR12_ENTITY_WLTH_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cr12_entity_wlth_code')) AS cr12_entity_wlth_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CR12_ENTITY_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'CR12_ENTITY_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_entity_created_by')) AS cr12_entity_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CR12_ENTITY_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CR12_ENTITY_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_entity_created_date')) AS cr12_entity_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CR12_ENTITY_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'CR12_ENTITY_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_entity_modified_by')) AS cr12_entity_modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CR12_ENTITY_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CR12_ENTITY_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'cr12_entity_modified_date')) AS cr12_entity_modified_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_entity_cr12_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
