-- source: GIB.tq_gis.gin_quot_sbu_dtls  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qd_code')   AS qd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qd_quot_code') AS qd_quot_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qd_unit_code') AS qd_unit_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qd_location_code') AS qd_location_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qd_date')  AS qd_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_quot_sbu_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
