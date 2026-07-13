-- source: COP.tq_crm.tqc_states  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'STS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'STS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sts_code')) AS sts_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STS_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'STS_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sts_cou_code')) AS sts_cou_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STS_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'STS_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'sts_sht_desc')) AS sts_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STS_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'STS_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'sts_name')) AS sts_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STS_AIMS_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'STS_AIMS_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sts_aims_code')) AS sts_aims_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STS_FETCHED_FROM_AIMS'), JSONExtractString(if(op = 'd', before_data, after_data), 'STS_FETCHED_FROM_AIMS'), JSONExtractString(if(op = 'd', before_data, after_data), 'sts_fetched_from_aims')) AS sts_fetched_from_aims,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STS_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'STS_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'sts_created_by')) AS sts_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STS_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'STS_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sts_created_date')) AS sts_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STS_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'STS_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'sts_modified_by')) AS sts_modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STS_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'STS_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sts_modified_date')) AS sts_modified_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWN_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TWN_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'twn_created_date')) AS twn_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWN_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'TWN_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'twn_created_by')) AS twn_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWN_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TWN_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'twn_modified_date')) AS twn_modified_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWN_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'TWN_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'twn_modified_by')) AS twn_modified_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_states'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
