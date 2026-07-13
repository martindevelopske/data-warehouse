-- source: COP.tq_crm.tqc_parties  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'PA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'pa_code')) AS pa_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PA_IDENTITY_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'PA_IDENTITY_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'pa_identity_type')) AS pa_identity_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PA_IDENTITY_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'PA_IDENTITY_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'pa_identity_number')) AS pa_identity_number,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PA_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'PA_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'pa_name')) AS pa_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PA_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'PA_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'pa_wef')) AS pa_wef,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PA_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'PA_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'pa_wet')) AS pa_wet,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PA_CATEGORY'), JSONExtractString(if(op = 'd', before_data, after_data), 'PA_CATEGORY'), JSONExtractString(if(op = 'd', before_data, after_data), 'pa_category')) AS pa_category,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PA_ISSUER_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PA_ISSUER_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'pa_issuer_cou_code')) AS pa_issuer_cou_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PA_RESIDENCE_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PA_RESIDENCE_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'pa_residence_cou_code')) AS pa_residence_cou_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PA_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'PA_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'pa_created_date')) AS pa_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PA_PROFILE_PICTURE'), JSONExtractString(if(op = 'd', before_data, after_data), 'PA_PROFILE_PICTURE'), JSONExtractString(if(op = 'd', before_data, after_data), 'pa_profile_picture')) AS pa_profile_picture,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PA_GENDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'PA_GENDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'pa_gender')) AS pa_gender,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PA_PIN_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'PA_PIN_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'pa_pin_number')) AS pa_pin_number,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PA_DATE_OF_BIRTH'), JSONExtractString(if(op = 'd', before_data, after_data), 'PA_DATE_OF_BIRTH'), JSONExtractString(if(op = 'd', before_data, after_data), 'pa_date_of_birth')) AS pa_date_of_birth,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PA_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PA_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'pa_org_code')) AS pa_org_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PA_ACCOUNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PA_ACCOUNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'pa_account_code')) AS pa_account_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PA_ORG_GRP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PA_ORG_GRP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'pa_org_grp_code')) AS pa_org_grp_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PA_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'PA_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'pa_created_by')) AS pa_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PA_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'PA_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'pa_modified_by')) AS pa_modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PA_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'PA_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'pa_modified_date')) AS pa_modified_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_parties'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
