-- source: GIB.tq_gis.gin_fire_dp  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'fdp_wall') AS fdp_wall,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fdp_roof') AS fdp_roof,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fdp_storey') AS fdp_storey,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fdp_trade') AS fdp_trade,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fdp_res_type') AS fdp_res_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fdp_occupancy') AS fdp_occupancy,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fdp_boarders') AS fdp_boarders,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fdp_unoccupied') AS fdp_unoccupied,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fdp_unocc_type') AS fdp_unocc_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fdp_ipp_code') AS fdp_ipp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fdp_ipu_code') AS fdp_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fdp_out_wall') AS fdp_out_wall,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fdp_out_roof') AS fdp_out_roof,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fdp_state_of_repair') AS fdp_state_of_repair,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fdp_security') AS fdp_security,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fdp_other_policies') AS fdp_other_policies,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fdp_location') AS fdp_location,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fdp_code')  AS fdp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fdp_qr_code') AS fdp_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fdp_qsr_code') AS fdp_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_fire_dp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
