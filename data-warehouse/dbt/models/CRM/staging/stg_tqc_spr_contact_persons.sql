-- source: CRM.tq_crm.tqc_spr_contact_persons  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spr_cnt_code') AS spr_cnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spr_code')  AS spr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spr_cnt_name') AS spr_cnt_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spr_cnt_title') AS spr_cnt_title,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spr_cnt_office_tel') AS spr_cnt_office_tel,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spr_cnt_home_tel') AS spr_cnt_home_tel,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spr_cnt_email') AS spr_cnt_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spr_cnt_wef_date') AS spr_cnt_wef_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spr_cnt_wet_date') AS spr_cnt_wet_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spr_cnt_twn_code') AS spr_cnt_twn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spr_cnt_physical_address') AS spr_cnt_physical_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spr_cnt_description') AS spr_cnt_description,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spr_cnt_sts_code') AS spr_cnt_sts_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spr_cnt_cou_code') AS spr_cnt_cou_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_spr_contact_persons'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
