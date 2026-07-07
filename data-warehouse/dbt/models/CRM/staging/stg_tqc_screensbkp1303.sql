-- source: CRM.tq_crm.tqc_screensbkp1303  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scr_code')  AS scr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scr_sbm_code') AS scr_sbm_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'scr_id')   AS scr_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'scr_label') AS scr_label,
  JSONExtractString(if(op = 'd', before_data, after_data), 'scr_label_json') AS scr_label_json,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scr_is_visible') AS scr_is_visible,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scr_order') AS scr_order,
  JSONExtractString(if(op = 'd', before_data, after_data), 'scr_presentation_type') AS scr_presentation_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'scr_target_entity_short_desc') AS scr_target_entity_short_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'scr_title_json') AS scr_title_json,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_screensbkp1303'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
