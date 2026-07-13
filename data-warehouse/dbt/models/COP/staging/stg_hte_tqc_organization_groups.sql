-- source: COP.tq_crm.hte_tqc_organization_groups  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GRP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'GRP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'grp_code')) AS grp_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GRP_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'GRP_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'grp_cou_code')) AS grp_cou_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GRP_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'GRP_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'grp_created_date')) AS grp_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GRP_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'GRP_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'grp_modified_date')) AS grp_modified_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GRP_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'GRP_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'grp_created_by')) AS grp_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GRP_LICENSE'), JSONExtractString(if(op = 'd', before_data, after_data), 'GRP_LICENSE'), JSONExtractString(if(op = 'd', before_data, after_data), 'grp_license')) AS grp_license,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GRP_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'GRP_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'grp_modified_by')) AS grp_modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GRP_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'GRP_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'grp_name')) AS grp_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GRP_PIN_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'GRP_PIN_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'grp_pin_no')) AS grp_pin_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GRP_REG_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'GRP_REG_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'grp_reg_no')) AS grp_reg_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GRP_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'GRP_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'grp_sht_desc')) AS grp_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GRP_VAT_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'GRP_VAT_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'grp_vat_number')) AS grp_vat_number,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ORG_LOGO4'), JSONExtractString(if(op = 'd', before_data, after_data), 'ORG_LOGO4'), JSONExtractString(if(op = 'd', before_data, after_data), 'org_logo4')) AS org_logo4,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_organization_groups'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
