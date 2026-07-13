-- source: COP.tq_crm.tqc_org_subdiv_prev_heads  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'OSDPH_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'OSDPH_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'osdph_code')) AS osdph_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OSDPH_OSD_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'OSDPH_OSD_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'osdph_osd_code')) AS osdph_osd_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OSDPH_PREV_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'OSDPH_PREV_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'osdph_prev_agn_code')) AS osdph_prev_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OSDPH_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'OSDPH_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'osdph_wet')) AS osdph_wet,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OSDPH_OSD_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'OSDPH_OSD_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'osdph_osd_id')) AS osdph_osd_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_org_subdiv_prev_heads'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
