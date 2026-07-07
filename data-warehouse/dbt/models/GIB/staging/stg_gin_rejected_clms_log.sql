-- source: GIB.tq_gis.gin_rejected_clms_log  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'rcl_claim_no') AS rcl_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rcl_rejected') AS rcl_rejected,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rcl_reasons_rejected') AS rcl_reasons_rejected,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rcl_rejected_by') AS rcl_rejected_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rcl_rejected_dt') AS rcl_rejected_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rcl_mail_sent') AS rcl_mail_sent,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rcl_mail_sent_dt') AS rcl_mail_sent_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rcl_cc_mail') AS rcl_cc_mail,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_rejected_clms_log'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
