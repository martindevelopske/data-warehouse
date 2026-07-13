-- source: COP.tq_crm.tqc_spr_contact_persons  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPR_CNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPR_CNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spr_cnt_code')) AS spr_cnt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spr_code')) AS spr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPR_CNT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPR_CNT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'spr_cnt_name')) AS spr_cnt_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPR_CNT_TITLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPR_CNT_TITLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'spr_cnt_title')) AS spr_cnt_title,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPR_CNT_OFFICE_TEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPR_CNT_OFFICE_TEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'spr_cnt_office_tel')) AS spr_cnt_office_tel,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPR_CNT_HOME_TEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPR_CNT_HOME_TEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'spr_cnt_home_tel')) AS spr_cnt_home_tel,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPR_CNT_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPR_CNT_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'spr_cnt_email')) AS spr_cnt_email,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPR_CNT_WEF_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPR_CNT_WEF_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'spr_cnt_wef_date')) AS spr_cnt_wef_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPR_CNT_WET_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPR_CNT_WET_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'spr_cnt_wet_date')) AS spr_cnt_wet_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPR_CNT_TWN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPR_CNT_TWN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spr_cnt_twn_code')) AS spr_cnt_twn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPR_CNT_PHYSICAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPR_CNT_PHYSICAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'spr_cnt_physical_address')) AS spr_cnt_physical_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPR_CNT_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPR_CNT_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'spr_cnt_description')) AS spr_cnt_description,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPR_CNT_STS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPR_CNT_STS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spr_cnt_sts_code')) AS spr_cnt_sts_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPR_CNT_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPR_CNT_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spr_cnt_cou_code')) AS spr_cnt_cou_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_spr_contact_persons'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
