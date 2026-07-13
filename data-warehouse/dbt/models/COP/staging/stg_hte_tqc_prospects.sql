-- source: COP.tq_crm.hte_tqc_prospects  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'PRS_LDS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PRS_LDS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'prs_lds_code')) AS prs_lds_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PRS_POSTAL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PRS_POSTAL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'prs_postal_code')) AS prs_postal_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'created_date')) AS created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'modified_date')) AS modified_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PRS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PRS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'prs_code')) AS prs_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PRS_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PRS_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'prs_cou_code')) AS prs_cou_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PRS_DOB'), JSONExtractString(if(op = 'd', before_data, after_data), 'PRS_DOB'), JSONExtractString(if(op = 'd', before_data, after_data), 'prs_dob')) AS prs_dob,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PRS_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PRS_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'prs_org_code')) AS prs_org_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PRS_PA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PRS_PA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'prs_pa_code')) AS prs_pa_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PRS_TWN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PRS_TWN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'prs_twn_code')) AS prs_twn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'created_by')) AS created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'modified_by')) AS modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PRS_CLNT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'PRS_CLNT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'prs_clnt_type')) AS prs_clnt_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PRS_CONTACT'), JSONExtractString(if(op = 'd', before_data, after_data), 'PRS_CONTACT'), JSONExtractString(if(op = 'd', before_data, after_data), 'prs_contact')) AS prs_contact,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PRS_CONTACT_TEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'PRS_CONTACT_TEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'prs_contact_tel')) AS prs_contact_tel,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PRS_EMAIL_ADDRS'), JSONExtractString(if(op = 'd', before_data, after_data), 'PRS_EMAIL_ADDRS'), JSONExtractString(if(op = 'd', before_data, after_data), 'prs_email_addrs')) AS prs_email_addrs,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PRS_ID_REG_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'PRS_ID_REG_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'prs_id_reg_no')) AS prs_id_reg_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PRS_MOBILE_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'PRS_MOBILE_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'prs_mobile_no')) AS prs_mobile_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PRS_OTHER_NAMES'), JSONExtractString(if(op = 'd', before_data, after_data), 'PRS_OTHER_NAMES'), JSONExtractString(if(op = 'd', before_data, after_data), 'prs_other_names')) AS prs_other_names,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PRS_PHYSICAL_ADDRS'), JSONExtractString(if(op = 'd', before_data, after_data), 'PRS_PHYSICAL_ADDRS'), JSONExtractString(if(op = 'd', before_data, after_data), 'prs_physical_addrs')) AS prs_physical_addrs,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PRS_PIN'), JSONExtractString(if(op = 'd', before_data, after_data), 'PRS_PIN'), JSONExtractString(if(op = 'd', before_data, after_data), 'prs_pin')) AS prs_pin,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PRS_POSTAL_ADDRS'), JSONExtractString(if(op = 'd', before_data, after_data), 'PRS_POSTAL_ADDRS'), JSONExtractString(if(op = 'd', before_data, after_data), 'prs_postal_addrs')) AS prs_postal_addrs,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PRS_SURNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'PRS_SURNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'prs_surname')) AS prs_surname,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PRS_TEL_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'PRS_TEL_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'prs_tel_no')) AS prs_tel_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PRS_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'PRS_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'prs_type')) AS prs_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_prospects'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
