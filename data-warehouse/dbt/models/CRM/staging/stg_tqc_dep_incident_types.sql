-- source: CRM.tq_crm.tqc_dep_incident_types  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'depict_code') AS depict_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'depict_inct_code') AS depict_inct_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'depict_inct_sht_desc') AS depict_inct_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'depict_dep_code') AS depict_dep_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'depict_idep_code') AS depict_idep_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'depict_priority_lvl') AS depict_priority_lvl,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'depict_esc_days') AS depict_esc_days,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'depict_close_days') AS depict_close_days,
  JSONExtractString(if(op = 'd', before_data, after_data), 'depict_escalate') AS depict_escalate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'depict_send_email') AS depict_send_email,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'depict_default_usr_code') AS depict_default_usr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_dep_incident_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
