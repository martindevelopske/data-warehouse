-- source: CRM.tq_crm.tqc_eft_header  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'eh_code')   AS eh_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eh_book_dt') AS eh_book_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eh_ref_no') AS eh_ref_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eh_our_acnt') AS eh_our_acnt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eh_desc')  AS eh_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eh_sent_yn') AS eh_sent_yn,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eh_fm_dt') AS eh_fm_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eh_to_dt') AS eh_to_dt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_eft_header'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
