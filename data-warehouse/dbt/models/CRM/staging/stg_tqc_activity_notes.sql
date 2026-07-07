-- source: CRM.tq_crm.tqc_activity_notes  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ant_code')  AS ant_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ant_acc_code') AS ant_acc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ant_contact_code') AS ant_contact_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ant_subject') AS ant_subject,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ant_notes') AS ant_notes,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ant_attachment') AS ant_attachment,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ant_act_code') AS ant_act_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ant_attachment_type') AS ant_attachment_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ant_file_name') AS ant_file_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_activity_notes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
