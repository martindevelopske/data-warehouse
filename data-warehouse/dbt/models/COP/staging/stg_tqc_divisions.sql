-- source: COP.tq_crm.tqc_divisions  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'DIV_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DIV_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'div_code')) AS div_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DIV_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'DIV_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'div_name')) AS div_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DIV_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'DIV_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'div_sht_desc')) AS div_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DIV_DIVISION_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'DIV_DIVISION_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'div_division_status')) AS div_division_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DIV_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DIV_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'div_org_code')) AS div_org_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DIV_ORDER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DIV_ORDER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'div_order')) AS div_order,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DIV_ASST_DIRECTOR'), JSONExtractString(if(op = 'd', before_data, after_data), 'DIV_ASST_DIRECTOR'), JSONExtractString(if(op = 'd', before_data, after_data), 'div_asst_director')) AS div_asst_director,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DIV_DIRECTOR'), JSONExtractString(if(op = 'd', before_data, after_data), 'DIV_DIRECTOR'), JSONExtractString(if(op = 'd', before_data, after_data), 'div_director')) AS div_director,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DIV_CONTACT_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'DIV_CONTACT_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'div_contact_email')) AS div_contact_email,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DIV_CONTACT_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'DIV_CONTACT_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'div_contact_no')) AS div_contact_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DIV_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'DIV_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'div_created_by')) AS div_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DIV_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'DIV_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'div_created_date')) AS div_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DIV_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'DIV_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'div_modified_by')) AS div_modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DIV_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'DIV_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'div_modified_date')) AS div_modified_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DIV_DEFAULT'), JSONExtractString(if(op = 'd', before_data, after_data), 'DIV_DEFAULT'), JSONExtractString(if(op = 'd', before_data, after_data), 'div_default')) AS div_default,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_divisions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
