-- source: GIB.tq_gis.gin_clm_business_persons  topic: GIB_tq_gis_low
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cbp_code')  AS cbp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cbp_id_no') AS cbp_id_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cbp_address') AS cbp_address,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cbp_tel')   AS cbp_tel,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cbp_mobile_no') AS cbp_mobile_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cbp_email') AS cbp_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cbp_type') AS cbp_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cbp_zip')  AS cbp_zip,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cbp_town') AS cbp_town,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cbp_cou_code') AS cbp_cou_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cbp_name') AS cbp_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpb_pin')  AS cpb_pin,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cbp_bbr_code') AS cbp_bbr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cbp_bank_acc_no') AS cbp_bank_acc_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cbp_bbr_swift_code') AS cbp_bbr_swift_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cbp_cld_code') AS cbp_cld_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_low
WHERE source_table = 'gin_clm_business_persons'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
