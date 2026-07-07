-- source: GIB.tq_gis.gin_vehicle_other_details  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vod_drv_exp_since') AS vod_drv_exp_since,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vod_drv_prone_to') AS vod_drv_prone_to,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vod_other_driver') AS vod_other_driver,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vod_licence_issue_dt') AS vod_licence_issue_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vod_licence_expiry_dt') AS vod_licence_expiry_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vod_other_driver_name') AS vod_other_driver_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vod_provisional_licence') AS vod_provisional_licence,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vod_prone_details') AS vod_prone_details,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vod_convict') AS vod_convict,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vod_convict_details') AS vod_convict_details,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vod_driver_dob') AS vod_driver_dob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vod_accident_details') AS vod_accident_details,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vod_license_no') AS vod_license_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vod_ipp_code') AS vod_ipp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vod_ipu_code') AS vod_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vod_other_driver_occupation') AS vod_other_driver_occupation,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vod_itemno') AS vod_itemno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vod_code')  AS vod_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vod_driver_pinno') AS vod_driver_pinno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vod_driver_gender') AS vod_driver_gender,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vod_pin_no') AS vod_pin_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vod_qr_code') AS vod_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vod_qsr_code') AS vod_qsr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vod_emp_no') AS vod_emp_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_vehicle_other_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
