-- source: COP.tq_crm.tqc_service_provider_systems  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sps_code')) AS sps_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPS_SPR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPS_SPR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sps_spr_code')) AS sps_spr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPS_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPS_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sps_sys_code')) AS sps_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPS_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPS_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'sps_wef')) AS sps_wef,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPS_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPS_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'sps_wet')) AS sps_wet,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPS_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPS_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'sps_created_by')) AS sps_created_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_service_provider_systems'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
