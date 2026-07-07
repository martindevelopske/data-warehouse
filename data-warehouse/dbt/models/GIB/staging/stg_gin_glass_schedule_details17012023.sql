-- source: GIB.tq_gis.gin_glass_schedule_details17012023  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsd_premises_desc') AS gsd_premises_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsd_property_insured') AS gsd_property_insured,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsd_indemnity_limit') AS gsd_indemnity_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsd_ipu_code') AS gsd_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsd_itemno') AS gsd_itemno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsd_qr_code') AS gsd_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsd_qsr_code') AS gsd_qsr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsd_min_amt') AS gsd_min_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsd_no_squares') AS gsd_no_squares,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsd_pos_glass') AS gsd_pos_glass,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsd_area_square') AS gsd_area_square,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsd_code')  AS gsd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsd_limit_amt') AS gsd_limit_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsd_position_glass') AS gsd_position_glass,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsd_dim_width') AS gsd_dim_width,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsd_dim_height') AS gsd_dim_height,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_glass_schedule_details17012023'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
