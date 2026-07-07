-- source: GIB.tq_gis.gin_aviation_hull_sch  topic: GIB_tq_gis_low
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ahs_ipu_code') AS ahs_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ahs_reg_no') AS ahs_reg_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ahs_make') AS ahs_make,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ahs_cubic_capacity') AS ahs_cubic_capacity,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ahs_yr_manft') AS ahs_yr_manft,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ahs_carry_capacity') AS ahs_carry_capacity,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ahs_seating_capacity') AS ahs_seating_capacity,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ahs_cock_capacity') AS ahs_cock_capacity,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ahs_value') AS ahs_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ahs_body_type') AS ahs_body_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ahs_cover_type') AS ahs_cover_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ahs_itemno') AS ahs_itemno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ahs_engine_no') AS ahs_engine_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ahs_color') AS ahs_color,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ahs_status') AS ahs_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ahs_code')  AS ahs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ahs_qr_code') AS ahs_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ahs_qsr_code') AS ahs_qsr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ahs_crew')  AS ahs_crew,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ahs_comb_single_lmt') AS ahs_comb_single_lmt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ahs_baggage') AS ahs_baggage,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ahs_legal_lmt') AS ahs_legal_lmt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ahs_serial_no') AS ahs_serial_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_low
WHERE source_table = 'gin_aviation_hull_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
