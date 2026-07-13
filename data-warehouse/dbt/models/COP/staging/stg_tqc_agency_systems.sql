-- source: COP.tq_crm.tqc_agency_systems  topic: COP_tq_crm_low
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'ASYS_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ASYS_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'asys_sys_code')) AS asys_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ASYS_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ASYS_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'asys_agn_code')) AS asys_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ASYS_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'ASYS_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'asys_wef')) AS asys_wef,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ASYS_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'ASYS_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'asys_wet')) AS asys_wet,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ASYS_COMMENT'), JSONExtractString(if(op = 'd', before_data, after_data), 'ASYS_COMMENT'), JSONExtractString(if(op = 'd', before_data, after_data), 'asys_comment')) AS asys_comment,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ASYS_OSD_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ASYS_OSD_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'asys_osd_code')) AS asys_osd_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ASYS_OSD_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ASYS_OSD_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'asys_osd_id')) AS asys_osd_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ASYS_AGN_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'ASYS_AGN_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'asys_agn_sht_desc')) AS asys_agn_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_low
WHERE lower(source_table) = 'tqc_agency_systems'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
