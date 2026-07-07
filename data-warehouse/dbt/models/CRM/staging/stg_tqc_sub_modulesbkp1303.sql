-- source: CRM.tq_crm.tqc_sub_modulesbkp1303  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sbm_code')  AS sbm_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sbm_mod_code') AS sbm_mod_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sbm_id')   AS sbm_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sbm_label') AS sbm_label,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sbm_label_json') AS sbm_label_json,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sbm_is_visible') AS sbm_is_visible,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sbm_order') AS sbm_order,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sbm_presentation_type') AS sbm_presentation_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_sub_modulesbkp1303'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
