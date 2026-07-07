-- source: GIB.tq_gis.gin_firets_workmens_position  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fwctsp_code') AS fwctsp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fwctsp_ipu_code') AS fwctsp_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fwctsp_position') AS fwctsp_position,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_firets_workmens_position'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
