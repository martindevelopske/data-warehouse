-- source: GIB.tq_gis.gin_commercial_vehicle_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cvs_code')  AS cvs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cvs_ipu_code') AS cvs_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cvs_reg_no') AS cvs_reg_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cvs_make') AS cvs_make,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cvs_cubic_capacity') AS cvs_cubic_capacity,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cvs_yr_manft') AS cvs_yr_manft,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cvs_carry_capacity') AS cvs_carry_capacity,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cvs_value') AS cvs_value,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cvs_itemno') AS cvs_itemno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cvs_qr_code') AS cvs_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cvs_qsr_code') AS cvs_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_commercial_vehicle_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
