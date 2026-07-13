-- source: COP.tq_crm.tqc_branch_names  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BNS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bns_code')) AS bns_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNS_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNS_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'bns_sht_desc')) AS bns_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNS_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNS_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'bns_name')) AS bns_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNS_PHY_ADDRS'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNS_PHY_ADDRS'), JSONExtractString(if(op = 'd', before_data, after_data), 'bns_phy_addrs')) AS bns_phy_addrs,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNS_EMAIL_ADDRS'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNS_EMAIL_ADDRS'), JSONExtractString(if(op = 'd', before_data, after_data), 'bns_email_addrs')) AS bns_email_addrs,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNS_POST_ADDRS'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNS_POST_ADDRS'), JSONExtractString(if(op = 'd', before_data, after_data), 'bns_post_addrs')) AS bns_post_addrs,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNS_TWN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BNS_TWN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bns_twn_code')) AS bns_twn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNS_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BNS_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bns_cou_code')) AS bns_cou_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNS_CONTACT'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNS_CONTACT'), JSONExtractString(if(op = 'd', before_data, after_data), 'bns_contact')) AS bns_contact,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNS_MANAGER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BNS_MANAGER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bns_manager')) AS bns_manager,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNS_TEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNS_TEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'bns_tel')) AS bns_tel,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNS_FAX'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNS_FAX'), JSONExtractString(if(op = 'd', before_data, after_data), 'bns_fax')) AS bns_fax,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNS_STATE_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BNS_STATE_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bns_state_code')) AS bns_state_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNS_ACC_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNS_ACC_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'bns_acc_type')) AS bns_acc_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNS_REGION'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNS_REGION'), JSONExtractString(if(op = 'd', before_data, after_data), 'bns_region')) AS bns_region,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNS_POST_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BNS_POST_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bns_post_code')) AS bns_post_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNS_SMS_SOURCE_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNS_SMS_SOURCE_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'bns_sms_source_code')) AS bns_sms_source_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNS_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNS_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'bns_created_by')) AS bns_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNS_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNS_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'bns_created_date')) AS bns_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNS_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNS_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'bns_modified_by')) AS bns_modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNS_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNS_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'bns_modified_date')) AS bns_modified_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNS_EMAIL_FROM'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNS_EMAIL_FROM'), JSONExtractString(if(op = 'd', before_data, after_data), 'bns_email_from')) AS bns_email_from,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNS_LOGO'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNS_LOGO'), JSONExtractString(if(op = 'd', before_data, after_data), 'bns_logo')) AS bns_logo,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ORGANIZATION_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ORGANIZATION_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'organization_id')) AS organization_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNS_ORGANIZATION_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNS_ORGANIZATION_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'bns_organization_id')) AS bns_organization_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_branch_names'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
