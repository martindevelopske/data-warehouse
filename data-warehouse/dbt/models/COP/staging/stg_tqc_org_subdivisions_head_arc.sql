-- source: COP.tq_crm.tqc_org_subdivisions_head_arc  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'ODH_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ODH_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'odh_code')) AS odh_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ODH_OSD_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ODH_OSD_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'odh_osd_code')) AS odh_osd_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ODH_OSD_DIV_HEAD_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ODH_OSD_DIV_HEAD_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'odh_osd_div_head_agn_code')) AS odh_osd_div_head_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ODH_WEF_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ODH_WEF_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'odh_wef_date')) AS odh_wef_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ODH_WET_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ODH_WET_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'odh_wet_date')) AS odh_wet_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_org_subdivisions_head_arc'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
