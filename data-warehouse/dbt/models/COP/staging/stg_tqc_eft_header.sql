-- source: COP.tq_crm.tqc_eft_header  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'EH_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'EH_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'eh_code')) AS eh_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EH_BOOK_DT'), JSONExtractString(if(op = 'd', before_data, after_data), 'EH_BOOK_DT'), JSONExtractString(if(op = 'd', before_data, after_data), 'eh_book_dt')) AS eh_book_dt,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EH_REF_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'EH_REF_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'eh_ref_no')) AS eh_ref_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EH_OUR_ACNT'), JSONExtractString(if(op = 'd', before_data, after_data), 'EH_OUR_ACNT'), JSONExtractString(if(op = 'd', before_data, after_data), 'eh_our_acnt')) AS eh_our_acnt,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EH_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'EH_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'eh_desc')) AS eh_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EH_SENT_YN'), JSONExtractString(if(op = 'd', before_data, after_data), 'EH_SENT_YN'), JSONExtractString(if(op = 'd', before_data, after_data), 'eh_sent_yn')) AS eh_sent_yn,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EH_FM_DT'), JSONExtractString(if(op = 'd', before_data, after_data), 'EH_FM_DT'), JSONExtractString(if(op = 'd', before_data, after_data), 'eh_fm_dt')) AS eh_fm_dt,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EH_TO_DT'), JSONExtractString(if(op = 'd', before_data, after_data), 'EH_TO_DT'), JSONExtractString(if(op = 'd', before_data, after_data), 'eh_to_dt')) AS eh_to_dt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_eft_header'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
