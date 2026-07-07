-- source: CRM.tq_crm.tqc_agent_types  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnty_code') AS agnty_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnty_type_sht_desc') AS agnty_type_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnty_type') AS agnty_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnty_act_code') AS agnty_act_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_agent_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
