-- source: CRM.tq_crm.tqc_transfers_items  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tti_code')  AS tti_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tti_tt_code') AS tti_tt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tti_item_code') AS tti_item_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tti_item_name') AS tti_item_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tti_item_sht_desc') AS tti_item_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tti_item_type') AS tti_item_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tti_trans_date') AS tti_trans_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tti_trans_to') AS tti_trans_to,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tti_trans_from') AS tti_trans_from,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tti_done_by') AS tti_done_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tti_done_date') AS tti_done_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tti_authorized') AS tti_authorized,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tti_authorized_by') AS tti_authorized_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tti_authorized_date') AS tti_authorized_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_transfers_items'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
