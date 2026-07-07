-- source: CRM.tq_crm.tqc_formsbkp1303  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'frm_code')  AS frm_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'frm_scr_code') AS frm_scr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'frm_id')   AS frm_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'frm_label') AS frm_label,
  JSONExtractString(if(op = 'd', before_data, after_data), 'frm_label_json') AS frm_label_json,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'frm_is_visible') AS frm_is_visible,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'frm_order') AS frm_order,
  JSONExtractString(if(op = 'd', before_data, after_data), 'frm_presentation_type') AS frm_presentation_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_formsbkp1303'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
