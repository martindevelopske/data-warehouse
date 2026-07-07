-- source: CRM.tq_crm.tqc_calendar_activities  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cala_code') AS cala_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cala_location') AS cala_location,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cala_title') AS cala_title,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cala_startadddays') AS cala_startadddays,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cala_starthour') AS cala_starthour,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cala_startmin') AS cala_startmin,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cala_endadddays') AS cala_endadddays,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cala_endaddhours') AS cala_endaddhours,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cala_endaddmin') AS cala_endaddmin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cala_user') AS cala_user,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cala_create_date') AS cala_create_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cala_memo') AS cala_memo,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cala_end_date') AS cala_end_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cala_start_date') AS cala_start_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_calendar_activities'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
