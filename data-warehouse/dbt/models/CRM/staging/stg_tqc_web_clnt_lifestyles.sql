-- source: CRM.tq_crm.tqc_web_clnt_lifestyles  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wlst_code') AS wlst_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wlst_wclnt_code') AS wlst_wclnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wlst_height') AS wlst_height,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wlst_weight') AS wlst_weight,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wlst_hazardous') AS wlst_hazardous,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wslt_wtquo_code') AS wslt_wtquo_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wlst_wclnt_type') AS wlst_wclnt_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wlst_height_unit') AS wlst_height_unit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wlst_weight_unit') AS wlst_weight_unit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wlst_bmi')  AS wlst_bmi,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wlst_period_alcohol') AS wlst_period_alcohol,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wlst_alcohol_frequency') AS wlst_alcohol_frequency,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wlst_alcohol_quantity') AS wlst_alcohol_quantity,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wlst_consume_alcohol') AS wlst_consume_alcohol,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wlst_period_tobacco') AS wlst_period_tobacco,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wlst_tobacco_frequency') AS wlst_tobacco_frequency,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wlst_tobacco_quantity') AS wlst_tobacco_quantity,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wlst_consume_tobacco') AS wlst_consume_tobacco,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wlst_travelled') AS wlst_travelled,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wlst_hazard_desc') AS wlst_hazard_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_web_clnt_lifestyles'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
