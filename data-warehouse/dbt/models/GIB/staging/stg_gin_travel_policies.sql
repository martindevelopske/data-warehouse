-- source: GIB.tq_gis.gin_travel_policies  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtp_pol_no') AS gtp_pol_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gtp_quot_code') AS gtp_quot_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtp_date_added') AS gtp_date_added,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_travel_policies'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
