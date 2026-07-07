-- source: GIB.tq_gis.gin_personal_accs  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pa_code')   AS pa_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pa_restrict_to_acc') AS pa_restrict_to_acc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pa_ext_travel_abr') AS pa_ext_travel_abr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pa_ext_travel_air') AS pa_ext_travel_air,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pa_ext_travel_car') AS pa_ext_travel_car,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pa_height') AS pa_height,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pa_good_health') AS pa_good_health,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pa_med_his') AS pa_med_his,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pa_phy_inf_defect') AS pa_phy_inf_defect,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pa_ipp_code') AS pa_ipp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pa_ipu_code') AS pa_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pa_class') AS pa_class,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pa_dob')   AS pa_dob,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pa_weight') AS pa_weight,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pa_pay_freq') AS pa_pay_freq,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pa_income') AS pa_income,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pa_pay_type') AS pa_pay_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pa_pay_mode') AS pa_pay_mode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pa_proposal_no') AS pa_proposal_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pa_kin_name') AS pa_kin_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pa_kin_tel') AS pa_kin_tel,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pa_qr_code') AS pa_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pa_qsr_code') AS pa_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_personal_accs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
