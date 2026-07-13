-- source: COP.tq_crm.tqc_client_directors  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTDIR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CLNTDIR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'clntdir_code')) AS clntdir_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTDIR_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CLNTDIR_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'clntdir_clnt_code')) AS clntdir_clnt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTDIR_YEAR'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CLNTDIR_YEAR'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'clntdir_year')) AS clntdir_year,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTDIR_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTDIR_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'clntdir_name')) AS clntdir_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTDIR_QUALIFICATIONS'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTDIR_QUALIFICATIONS'), JSONExtractString(if(op = 'd', before_data, after_data), 'clntdir_qualifications')) AS clntdir_qualifications,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTDIR_PCT_HOLDG'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CLNTDIR_PCT_HOLDG'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'clntdir_pct_holdg')) AS clntdir_pct_holdg,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTDIR_DESIGNATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTDIR_DESIGNATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'clntdir_designation')) AS clntdir_designation,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTDIR_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTDIR_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'clntdir_address')) AS clntdir_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTDIR_DATE_OF_BIRTH'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTDIR_DATE_OF_BIRTH'), JSONExtractString(if(op = 'd', before_data, after_data), 'clntdir_date_of_birth')) AS clntdir_date_of_birth,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTDIR_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTDIR_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'clntdir_email')) AS clntdir_email,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTDIR_GENDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTDIR_GENDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'clntdir_gender')) AS clntdir_gender,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTDIR_MEANS_OF_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTDIR_MEANS_OF_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'clntdir_means_of_id')) AS clntdir_means_of_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTDIR_MEANS_OF_ID_VAL'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTDIR_MEANS_OF_ID_VAL'), JSONExtractString(if(op = 'd', before_data, after_data), 'clntdir_means_of_id_val')) AS clntdir_means_of_id_val,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTDIR_NATIONALITY'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTDIR_NATIONALITY'), JSONExtractString(if(op = 'd', before_data, after_data), 'clntdir_nationality')) AS clntdir_nationality,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTDIR_OCCUPATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTDIR_OCCUPATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'clntdir_occupation')) AS clntdir_occupation,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTDIR_PHONE_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTDIR_PHONE_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'clntdir_phone_no')) AS clntdir_phone_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTDIR_PLACE_OF_BIRTH'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTDIR_PLACE_OF_BIRTH'), JSONExtractString(if(op = 'd', before_data, after_data), 'clntdir_place_of_birth')) AS clntdir_place_of_birth,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTDIR_POBCOUNTRY'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTDIR_POBCOUNTRY'), JSONExtractString(if(op = 'd', before_data, after_data), 'clntdir_pobcountry')) AS clntdir_pobcountry,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTDIR_POBSTATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTDIR_POBSTATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'clntdir_pobstate')) AS clntdir_pobstate,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTDIR_POBTOWN'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTDIR_POBTOWN'), JSONExtractString(if(op = 'd', before_data, after_data), 'clntdir_pobtown')) AS clntdir_pobtown,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTDIR_SOURCE_OF_INCOME'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTDIR_SOURCE_OF_INCOME'), JSONExtractString(if(op = 'd', before_data, after_data), 'clntdir_source_of_income')) AS clntdir_source_of_income,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTDIR_TAX_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTDIR_TAX_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'clntdir_tax_no')) AS clntdir_tax_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTDIR_TITLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTDIR_TITLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'clntdir_title')) AS clntdir_title,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_client_directors'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
