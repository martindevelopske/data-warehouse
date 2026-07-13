-- source: COP.tq_crm.tqc_staged_currency_rates  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'STGCR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'STGCR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'stgcr_code')) AS stgcr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STGCR_CUR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'STGCR_CUR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'stgcr_cur_code')) AS stgcr_cur_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STGCR_BASE_CUR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'STGCR_BASE_CUR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'stgcr_base_cur_code')) AS stgcr_base_cur_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STGCR_RATE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'STGCR_RATE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'stgcr_rate')) AS stgcr_rate,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STGCR_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'STGCR_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'stgcr_wef')) AS stgcr_wef,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STGCR_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'STGCR_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'stgcr_wet')) AS stgcr_wet,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STGCR_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'STGCR_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'stgcr_created_by')) AS stgcr_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STGCR_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'STGCR_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'stgcr_created_date')) AS stgcr_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STGCR_AUTHORIZED'), JSONExtractString(if(op = 'd', before_data, after_data), 'STGCR_AUTHORIZED'), JSONExtractString(if(op = 'd', before_data, after_data), 'stgcr_authorized')) AS stgcr_authorized,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STGCR_AUTHORIZED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'STGCR_AUTHORIZED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'stgcr_authorized_by')) AS stgcr_authorized_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STGCR_AUTHORIZED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'STGCR_AUTHORIZED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'stgcr_authorized_date')) AS stgcr_authorized_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'modified_by')) AS modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'modified_date')) AS modified_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_staged_currency_rates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
