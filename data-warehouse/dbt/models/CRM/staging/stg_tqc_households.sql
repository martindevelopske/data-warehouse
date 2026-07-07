-- source: CRM.tq_crm.tqc_households  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hh_id')     AS hh_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hh_name')  AS hh_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hh_head')   AS hh_head,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hh_created_by') AS hh_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hh_date_created') AS hh_date_created,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hh_category') AS hh_category,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_households'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
