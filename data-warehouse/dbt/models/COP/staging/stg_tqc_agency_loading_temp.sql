-- source: COP.tq_crm.tqc_agency_loading_temp  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGN_ACCOUNT_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGN_ACCOUNT_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'agn_account_code')) AS agn_account_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGN_ACCOUNT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGN_ACCOUNT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'agn_account_type')) AS agn_account_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGN_ACCOUNT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGN_ACCOUNT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'agn_account_name')) AS agn_account_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGN_ADDRESS1'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGN_ADDRESS1'), JSONExtractString(if(op = 'd', before_data, after_data), 'agn_address1')) AS agn_address1,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGN_ADDRESS2'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGN_ADDRESS2'), JSONExtractString(if(op = 'd', before_data, after_data), 'agn_address2')) AS agn_address2,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGN_CITY_TOWN_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGN_CITY_TOWN_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'agn_city_town_code')) AS agn_city_town_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGN_GENDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGN_GENDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'agn_gender')) AS agn_gender,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGN_CONTACT_PERSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGN_CONTACT_PERSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'agn_contact_person')) AS agn_contact_person,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGN_PHONE_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGN_PHONE_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'agn_phone_number')) AS agn_phone_number,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGN_FAX_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGN_FAX_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'agn_fax_number')) AS agn_fax_number,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGN_EMAIL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGN_EMAIL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'agn_email_address')) AS agn_email_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGN_JOINING_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGN_JOINING_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'agn_joining_date')) AS agn_joining_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGN_POSTED_ON'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGN_POSTED_ON'), JSONExtractString(if(op = 'd', before_data, after_data), 'agn_posted_on')) AS agn_posted_on,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGN_BRANCH'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGN_BRANCH'), JSONExtractString(if(op = 'd', before_data, after_data), 'agn_branch')) AS agn_branch,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGN_OLD_BRANCH'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGN_OLD_BRANCH'), JSONExtractString(if(op = 'd', before_data, after_data), 'agn_old_branch')) AS agn_old_branch,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGN_NL_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGN_NL_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'agn_nl_code')) AS agn_nl_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGN_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AGN_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'agn_id')) AS agn_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_agency_loading_temp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
