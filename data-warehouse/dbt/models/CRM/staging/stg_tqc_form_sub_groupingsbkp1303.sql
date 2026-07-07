-- source: CRM.tq_crm.tqc_form_sub_groupingsbkp1303  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fsb_code')  AS fsb_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fsb_frg_code') AS fsb_frg_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fsb_id')   AS fsb_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fsb_label') AS fsb_label,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fsb_label_json') AS fsb_label_json,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fsb_add_btn_label_json') AS fsb_add_btn_label_json,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fsb_order') AS fsb_order,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fsb_is_visible') AS fsb_is_visible,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fsb_presentation_type') AS fsb_presentation_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_form_sub_groupingsbkp1303'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
