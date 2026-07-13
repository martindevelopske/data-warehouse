-- source: COP.tq_crm.tqc_transfers  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tt_code')) AS tt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TT_TRANS_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TT_TRANS_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tt_trans_type')) AS tt_trans_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TT_TRANS_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TT_TRANS_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tt_trans_date')) AS tt_trans_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TT_TRANS_TO_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TT_TRANS_TO_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tt_trans_to_code')) AS tt_trans_to_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TT_TRANS_TO_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'TT_TRANS_TO_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'tt_trans_to_name')) AS tt_trans_to_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TT_TRANS_FROM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TT_TRANS_FROM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tt_trans_from_code')) AS tt_trans_from_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TT_TRANS_FROM_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'TT_TRANS_FROM_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'tt_trans_from_name')) AS tt_trans_from_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TT_DONE_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'TT_DONE_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'tt_done_by')) AS tt_done_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TT_DONE_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TT_DONE_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tt_done_date')) AS tt_done_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TT_AUTHORIZED'), JSONExtractString(if(op = 'd', before_data, after_data), 'TT_AUTHORIZED'), JSONExtractString(if(op = 'd', before_data, after_data), 'tt_authorized')) AS tt_authorized,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TT_AUTHORIZED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'TT_AUTHORIZED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'tt_authorized_by')) AS tt_authorized_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TT_AUTHORIZED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TT_AUTHORIZED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tt_authorized_date')) AS tt_authorized_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_transfers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
