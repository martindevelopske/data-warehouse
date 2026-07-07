-- source: GIB.tq_gis.api_web_risk_rec  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipuw_code') AS ipuw_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipuw_id')   AS ipuw_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipuw_polw_id') AS ipuw_polw_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ipuw_property_id') AS ipuw_property_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ipuw_desc') AS ipuw_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ipuw_bind_desc') AS ipuw_bind_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ipuw_wef') AS ipuw_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ipuw_wet') AS ipuw_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ipuw_covt_sht_desc') AS ipuw_covt_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ipuw_covt_desc') AS ipuw_covt_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipuw_value') AS ipuw_value,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipuw_scl_code') AS ipuw_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ipuw_scl_desc') AS ipuw_scl_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipuw_ipu_code') AS ipuw_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipuw_premium') AS ipuw_premium,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipuw_clntw_code') AS ipuw_clntw_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipuw_cert_no') AS ipuw_cert_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ipuw_scl_short_desc') AS ipuw_scl_short_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipuw_comm_rate') AS ipuw_comm_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipuw_pwl_code') AS ipuw_pwl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipuw_ins_ipu_code') AS ipuw_ins_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipuw_prev_scl_code') AS ipuw_prev_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ipuw_prev_property_id') AS ipuw_prev_property_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ipuw_add_edit') AS ipuw_add_edit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipuw_polw_code') AS ipuw_polw_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipuw_commission') AS ipuw_commission,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ipuw_vehicle_make') AS ipuw_vehicle_make,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ipuw_vehicle_model') AS ipuw_vehicle_model,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ipuw_model_yr') AS ipuw_model_yr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipuw_bind_code') AS ipuw_bind_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'api_web_risk_rec'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
