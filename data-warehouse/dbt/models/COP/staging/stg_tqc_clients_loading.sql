-- source: COP.tq_crm.tqc_clients_loading  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNT_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNT_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_code')) AS clnt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNT_INSURED'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNT_INSURED'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_insured')) AS clnt_insured,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNT_ADDRESS1'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNT_ADDRESS1'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_address1')) AS clnt_address1,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNT_ADDRESS2'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNT_ADDRESS2'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_address2')) AS clnt_address2,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNT_TOWN'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNT_TOWN'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_town')) AS clnt_town,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNT_PHONE1'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNT_PHONE1'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_phone1')) AS clnt_phone1,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNT_PHONE2'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNT_PHONE2'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_phone2')) AS clnt_phone2,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNT_FAX'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNT_FAX'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_fax')) AS clnt_fax,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNT_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNT_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_email')) AS clnt_email,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNT_GENDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNT_GENDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_gender')) AS clnt_gender,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNT_TITLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNT_TITLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_title')) AS clnt_title,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNT_POLICY_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNT_POLICY_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_policy_number')) AS clnt_policy_number,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNT_AGN_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNT_AGN_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_agn_code')) AS clnt_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNT_POSTED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNT_POSTED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_posted_by')) AS clnt_posted_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNT_POSTED_ON'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNT_POSTED_ON'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_posted_on')) AS clnt_posted_on,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNT_BRANCH'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNT_BRANCH'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_branch')) AS clnt_branch,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNT_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CLNT_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'clnt_id')) AS clnt_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_clients_loading'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
