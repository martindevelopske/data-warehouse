-- source: GIB.tq_gis.gin_risk_stp_temp_data  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'stpr_stp_code') AS stpr_stp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'stpr_property_id') AS stpr_property_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'stpr_desc') AS stpr_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'stpr_scl_code') AS stpr_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'stpr_scl_desc') AS stpr_scl_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'stpr_cvt_code') AS stpr_cvt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'stpr_cvt_desc') AS stpr_cvt_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'stpr_bind_code') AS stpr_bind_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'stpr_bind_desc') AS stpr_bind_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'stpr_sect_code') AS stpr_sect_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'stpr_sect_desc') AS stpr_sect_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'stpr_limit') AS stpr_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'stpr_sct_but_charge') AS stpr_sct_but_charge,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'stpr_rsk_but_charge') AS stpr_rsk_but_charge,
  JSONExtractString(if(op = 'd', before_data, after_data), 'stpr_make') AS stpr_make,
  JSONExtractString(if(op = 'd', before_data, after_data), 'stpr_model') AS stpr_model,
  JSONExtractString(if(op = 'd', before_data, after_data), 'stpr_yom') AS stpr_yom,
  JSONExtractString(if(op = 'd', before_data, after_data), 'stpr_cc')  AS stpr_cc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'stpr_engineno') AS stpr_engineno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'stpr_chasisno') AS stpr_chasisno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'stpr_wef') AS stpr_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'stpr_wet') AS stpr_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'stpr_rsk_si') AS stpr_rsk_si,
  JSONExtractString(if(op = 'd', before_data, after_data), 'stpr_passport_no') AS stpr_passport_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'stpr_from_location') AS stpr_from_location,
  JSONExtractString(if(op = 'd', before_data, after_data), 'stpr_action_type') AS stpr_action_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'stpr_gis_ipu_code') AS stpr_gis_ipu_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_risk_stp_temp_data'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
