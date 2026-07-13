-- source: COP.tq_crm.tqc_towns  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TWN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'twn_code')) AS twn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWN_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TWN_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'twn_cou_code')) AS twn_cou_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWN_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'TWN_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'twn_sht_desc')) AS twn_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWN_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'TWN_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'twn_name')) AS twn_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWN_STS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TWN_STS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'twn_sts_code')) AS twn_sts_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWN_AIMS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TWN_AIMS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'twn_aims_code')) AS twn_aims_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWN_AIMS_DIST_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TWN_AIMS_DIST_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'twn_aims_dist_code')) AS twn_aims_dist_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWN_FETCHED_FROM_AIMS'), JSONExtractString(if(op = 'd', before_data, after_data), 'TWN_FETCHED_FROM_AIMS'), JSONExtractString(if(op = 'd', before_data, after_data), 'twn_fetched_from_aims')) AS twn_fetched_from_aims,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWN_DIST_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TWN_DIST_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'twn_dist_code')) AS twn_dist_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWN_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'TWN_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'twn_created_by')) AS twn_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWN_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TWN_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'twn_created_date')) AS twn_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWN_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'TWN_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'twn_modified_by')) AS twn_modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWN_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TWN_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'twn_modified_date')) AS twn_modified_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_towns'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
