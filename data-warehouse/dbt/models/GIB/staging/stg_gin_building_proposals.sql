-- source: GIB.tq_gis.gin_building_proposals  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'bup_building_no') AS bup_building_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bup_wall') AS bup_wall,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bup_roof') AS bup_roof,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bup_storey') AS bup_storey,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bup_trade') AS bup_trade,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bup_res_type') AS bup_res_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bup_occupancy') AS bup_occupancy,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bup_boarders') AS bup_boarders,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bup_unoccupied') AS bup_unoccupied,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bup_unocc_type') AS bup_unocc_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bup_ipp_code') AS bup_ipp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bup_ipu_code') AS bup_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bup_out_wall') AS bup_out_wall,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bup_out_roof') AS bup_out_roof,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bup_state_of_repair') AS bup_state_of_repair,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bup_security') AS bup_security,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_building_proposals'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
