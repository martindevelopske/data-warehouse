-- source: GIB.tq_gis.gin_web_pol_notifications  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poln_code') AS poln_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'poln_mode') AS poln_mode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'poln_recipient') AS poln_recipient,
  JSONExtractString(if(op = 'd', before_data, after_data), 'poln_message') AS poln_message,
  JSONExtractString(if(op = 'd', before_data, after_data), 'poln_attachment') AS poln_attachment,
  JSONExtractString(if(op = 'd', before_data, after_data), 'poln_subject') AS poln_subject,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poln_batch_no') AS poln_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'poln_sent') AS poln_sent,
  JSONExtractString(if(op = 'd', before_data, after_data), 'poln_fail_reason') AS poln_fail_reason,
  JSONExtractString(if(op = 'd', before_data, after_data), 'poln_tran_type') AS poln_tran_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'poln_cc')  AS poln_cc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'polin_date_sent') AS polin_date_sent,
  JSONExtractString(if(op = 'd', before_data, after_data), 'poln_date_sent') AS poln_date_sent,
  JSONExtractString(if(op = 'd', before_data, after_data), 'poln_prepared_by') AS poln_prepared_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_pol_notifications'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
