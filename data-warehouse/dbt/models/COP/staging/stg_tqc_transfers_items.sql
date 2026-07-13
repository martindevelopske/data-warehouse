-- source: COP.tq_crm.tqc_transfers_items  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TTI_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TTI_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tti_code')) AS tti_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TTI_TT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TTI_TT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tti_tt_code')) AS tti_tt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TTI_ITEM_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TTI_ITEM_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tti_item_code')) AS tti_item_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TTI_ITEM_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'TTI_ITEM_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'tti_item_name')) AS tti_item_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TTI_ITEM_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'TTI_ITEM_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'tti_item_sht_desc')) AS tti_item_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TTI_ITEM_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TTI_ITEM_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tti_item_type')) AS tti_item_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TTI_TRANS_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TTI_TRANS_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tti_trans_date')) AS tti_trans_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TTI_TRANS_TO'), JSONExtractString(if(op = 'd', before_data, after_data), 'TTI_TRANS_TO'), JSONExtractString(if(op = 'd', before_data, after_data), 'tti_trans_to')) AS tti_trans_to,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TTI_TRANS_FROM'), JSONExtractString(if(op = 'd', before_data, after_data), 'TTI_TRANS_FROM'), JSONExtractString(if(op = 'd', before_data, after_data), 'tti_trans_from')) AS tti_trans_from,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TTI_DONE_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'TTI_DONE_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'tti_done_by')) AS tti_done_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TTI_DONE_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TTI_DONE_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tti_done_date')) AS tti_done_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TTI_AUTHORIZED'), JSONExtractString(if(op = 'd', before_data, after_data), 'TTI_AUTHORIZED'), JSONExtractString(if(op = 'd', before_data, after_data), 'tti_authorized')) AS tti_authorized,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TTI_AUTHORIZED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'TTI_AUTHORIZED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'tti_authorized_by')) AS tti_authorized_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TTI_AUTHORIZED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TTI_AUTHORIZED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tti_authorized_date')) AS tti_authorized_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_transfers_items'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
