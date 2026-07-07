-- source: GIB.tq_gis.gin_motor_pool_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpl_code')  AS mpl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpl_ipu_code') AS mpl_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpl_reg_no') AS mpl_reg_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpl_make') AS mpl_make,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpl_cubic_capacity') AS mpl_cubic_capacity,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpl_yr_manft') AS mpl_yr_manft,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpl_carry_capacity') AS mpl_carry_capacity,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpl_value') AS mpl_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpl_body_type') AS mpl_body_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpl_cover_type') AS mpl_cover_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_motor_pool_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
