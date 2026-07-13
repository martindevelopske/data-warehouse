-- source: COP.tq_crm.tqc_iprs_data  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'IPRS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'IPRS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'iprs_code')) AS iprs_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'IPRS_IDNO'), JSONExtractString(if(op = 'd', before_data, after_data), 'IPRS_IDNO'), JSONExtractString(if(op = 'd', before_data, after_data), 'iprs_idno')) AS iprs_idno,
  if(JSONHas(if(op = 'd', before_data, after_data), 'IPRS_PINNO'), JSONExtractString(if(op = 'd', before_data, after_data), 'IPRS_PINNO'), JSONExtractString(if(op = 'd', before_data, after_data), 'iprs_pinno')) AS iprs_pinno,
  if(JSONHas(if(op = 'd', before_data, after_data), 'IPRS_PASSPORT'), JSONExtractString(if(op = 'd', before_data, after_data), 'IPRS_PASSPORT'), JSONExtractString(if(op = 'd', before_data, after_data), 'iprs_passport')) AS iprs_passport,
  if(JSONHas(if(op = 'd', before_data, after_data), 'IPRS_DOB'), JSONExtractString(if(op = 'd', before_data, after_data), 'IPRS_DOB'), JSONExtractString(if(op = 'd', before_data, after_data), 'iprs_dob')) AS iprs_dob,
  if(JSONHas(if(op = 'd', before_data, after_data), 'IPRS_FIRSTNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'IPRS_FIRSTNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'iprs_firstname')) AS iprs_firstname,
  if(JSONHas(if(op = 'd', before_data, after_data), 'IPRS_SURNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'IPRS_SURNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'iprs_surname')) AS iprs_surname,
  if(JSONHas(if(op = 'd', before_data, after_data), 'IPRS_OTHERNAMES'), JSONExtractString(if(op = 'd', before_data, after_data), 'IPRS_OTHERNAMES'), JSONExtractString(if(op = 'd', before_data, after_data), 'iprs_othernames')) AS iprs_othernames,
  if(JSONHas(if(op = 'd', before_data, after_data), 'IPRS_GENDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'IPRS_GENDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'iprs_gender')) AS iprs_gender,
  if(JSONHas(if(op = 'd', before_data, after_data), 'IPRS_FETCH_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'IPRS_FETCH_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'iprs_fetch_type')) AS iprs_fetch_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'IPRS_VALIDATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'IPRS_VALIDATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'iprs_validated_by')) AS iprs_validated_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'IPRS_VALIDATED_DT'), JSONExtractString(if(op = 'd', before_data, after_data), 'IPRS_VALIDATED_DT'), JSONExtractString(if(op = 'd', before_data, after_data), 'iprs_validated_dt')) AS iprs_validated_dt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_iprs_data'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
