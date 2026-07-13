-- source: COP.tq_crm.tqc_client_signatories  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNSIG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CLNSIG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'clnsig_code')) AS clnsig_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNSIG_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNSIG_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnsig_address')) AS clnsig_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNSIG_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CLNSIG_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'clnsig_clnt_code')) AS clnsig_clnt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNSIG_DATE_OF_BIRTH'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNSIG_DATE_OF_BIRTH'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnsig_date_of_birth')) AS clnsig_date_of_birth,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNSIG_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNSIG_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnsig_email')) AS clnsig_email,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNSIG_GENDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNSIG_GENDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnsig_gender')) AS clnsig_gender,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNSIG_MEANS_OF_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNSIG_MEANS_OF_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnsig_means_of_id')) AS clnsig_means_of_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNSIG_MEANS_OF_ID_VAL'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNSIG_MEANS_OF_ID_VAL'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnsig_means_of_id_val')) AS clnsig_means_of_id_val,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNSIG_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNSIG_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnsig_name')) AS clnsig_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNSIG_NATIONALITY'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNSIG_NATIONALITY'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnsig_nationality')) AS clnsig_nationality,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNSIG_OCCUPATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNSIG_OCCUPATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnsig_occupation')) AS clnsig_occupation,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNSIG_PHONE_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNSIG_PHONE_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnsig_phone_no')) AS clnsig_phone_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNSIG_PLACE_OF_BIRTH'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNSIG_PLACE_OF_BIRTH'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnsig_place_of_birth')) AS clnsig_place_of_birth,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNSIG_POB_COUNTRY'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNSIG_POB_COUNTRY'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnsig_pob_country')) AS clnsig_pob_country,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNSIG_POB_STATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNSIG_POB_STATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnsig_pob_state')) AS clnsig_pob_state,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNSIG_POB_TOWN'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNSIG_POB_TOWN'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnsig_pob_town')) AS clnsig_pob_town,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNSIG_SOURCE_OF_INCOME'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNSIG_SOURCE_OF_INCOME'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnsig_source_of_income')) AS clnsig_source_of_income,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNSIG_TAX_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNSIG_TAX_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnsig_tax_no')) AS clnsig_tax_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNSIG_TITLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNSIG_TITLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnsig_title')) AS clnsig_title,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_client_signatories'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
