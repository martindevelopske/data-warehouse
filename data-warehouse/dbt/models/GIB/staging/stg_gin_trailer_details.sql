-- source: GIB.tq_gis.gin_trailer_details  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'trail_trailer_reg_no') AS trail_trailer_reg_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trail_ipp_code') AS trail_ipp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trail_ipu_code') AS trail_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trail_nof_trailer') AS trail_nof_trailer,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trail_carry_capacity') AS trail_carry_capacity,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trail_trailer_value') AS trail_trailer_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trail_model') AS trail_model,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_trailer_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
