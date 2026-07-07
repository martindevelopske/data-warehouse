-- source: CRM.tq_crm.tqc_error_context  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'errc_id')   AS errc_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'errc_erri_id') AS errc_erri_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'errc_name') AS errc_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'errc_value') AS errc_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'errc_created_on') AS errc_created_on,
  JSONExtractString(if(op = 'd', before_data, after_data), 'errc_created_by') AS errc_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'errc_changed_on') AS errc_changed_on,
  JSONExtractString(if(op = 'd', before_data, after_data), 'errc_changed_by') AS errc_changed_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_error_context'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
