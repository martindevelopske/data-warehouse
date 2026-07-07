-- source: GIB.tq_gis.gin_mail_register  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mail_code') AS mail_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mail_bd_brn_code') AS mail_bd_brn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_bd_dept_code') AS mail_bd_dept_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_receive_date') AS mail_receive_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_origin') AS mail_origin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_addressed_to') AS mail_addressed_to,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_received_by') AS mail_received_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_ma_code') AS mail_ma_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_action_alloc_dt') AS mail_action_alloc_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_action_alloc_by') AS mail_action_alloc_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_action_by') AS mail_action_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_action_date') AS mail_action_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_auth_by') AS mail_auth_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_auth_date') AS mail_auth_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_mt_code') AS mail_mt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_remarks') AS mail_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_read') AS mail_read,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_read_by') AS mail_read_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_allocated_to') AS mail_allocated_to,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_alloc_to') AS mail_alloc_to,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_mail_register'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
