-- source: CRM.tq_crm.tqc_org_subdiv_prev_heads  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'osdph_code') AS osdph_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'osdph_osd_code') AS osdph_osd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'osdph_prev_agn_code') AS osdph_prev_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'osdph_wet') AS osdph_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'osdph_osd_id') AS osdph_osd_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_org_subdiv_prev_heads'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
