-- source: COP.tq_crm.tqc_org_subdivisions  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'OSD_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'OSD_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'osd_code')) AS osd_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OSD_PARENT_OSD_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'OSD_PARENT_OSD_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'osd_parent_osd_code')) AS osd_parent_osd_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OSD_DLT_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'OSD_DLT_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'osd_dlt_code')) AS osd_dlt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OSD_ODL_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'OSD_ODL_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'osd_odl_code')) AS osd_odl_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OSD_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'OSD_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'osd_name')) AS osd_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OSD_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'OSD_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'osd_wef')) AS osd_wef,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OSD_DIV_HEAD_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'OSD_DIV_HEAD_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'osd_div_head_agn_code')) AS osd_div_head_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OSD_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'OSD_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'osd_sys_code')) AS osd_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OSD_BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'OSD_BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'osd_brn_code')) AS osd_brn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OSD_REG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'OSD_REG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'osd_reg_code')) AS osd_reg_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OSD_POST_LEVEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'OSD_POST_LEVEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'osd_post_level')) AS osd_post_level,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OSD_MANAGER_ALLWD'), JSONExtractString(if(op = 'd', before_data, after_data), 'OSD_MANAGER_ALLWD'), JSONExtractString(if(op = 'd', before_data, after_data), 'osd_manager_allwd')) AS osd_manager_allwd,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OSD_OVER_COMM_EARN'), JSONExtractString(if(op = 'd', before_data, after_data), 'OSD_OVER_COMM_EARN'), JSONExtractString(if(op = 'd', before_data, after_data), 'osd_over_comm_earn')) AS osd_over_comm_earn,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OSD_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'OSD_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'osd_id')) AS osd_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OSD_PARENT_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'OSD_PARENT_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'osd_parent_id')) AS osd_parent_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OSD_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'OSD_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'osd_wet')) AS osd_wet,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OSD_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'OSD_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'osd_status')) AS osd_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OSD_LOCATION_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'OSD_LOCATION_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'osd_location_code')) AS osd_location_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OSD_LOCATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'OSD_LOCATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'osd_location')) AS osd_location,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OSD_URBAN_AREA'), JSONExtractString(if(op = 'd', before_data, after_data), 'OSD_URBAN_AREA'), JSONExtractString(if(op = 'd', before_data, after_data), 'osd_urban_area')) AS osd_urban_area,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OSD_COMPT_OV_ON_OWN_BUSS'), JSONExtractString(if(op = 'd', before_data, after_data), 'OSD_COMPT_OV_ON_OWN_BUSS'), JSONExtractString(if(op = 'd', before_data, after_data), 'osd_compt_ov_on_own_buss')) AS osd_compt_ov_on_own_buss,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OSD_AGN_SEQ_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'OSD_AGN_SEQ_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'osd_agn_seq_no')) AS osd_agn_seq_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OSD_UNIT_PREFIX'), JSONExtractString(if(op = 'd', before_data, after_data), 'OSD_UNIT_PREFIX'), JSONExtractString(if(op = 'd', before_data, after_data), 'osd_unit_prefix')) AS osd_unit_prefix,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_org_subdivisions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
