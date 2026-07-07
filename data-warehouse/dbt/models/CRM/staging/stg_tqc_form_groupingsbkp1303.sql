-- source: CRM.tq_crm.tqc_form_groupingsbkp1303  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'frg_code')  AS frg_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'frg_frm_code') AS frg_frm_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'frg_id')   AS frg_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'frg_label') AS frg_label,
  JSONExtractString(if(op = 'd', before_data, after_data), 'frg_label_json') AS frg_label_json,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'frg_order') AS frg_order,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'frg_scr_code') AS frg_scr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'frg_is_visible') AS frg_is_visible,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'frg_sbm_code') AS frg_sbm_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'frg_presentation_type') AS frg_presentation_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_form_groupingsbkp1303'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
