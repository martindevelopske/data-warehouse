-- source: GIB.tq_gis.gin_court_hearing_dates  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gchd_code') AS gchd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gchd_gcc_code') AS gchd_gcc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gchd_date') AS gchd_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gchd_hearing_date') AS gchd_hearing_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gchd_remarks') AS gchd_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gchd_status') AS gchd_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gchd_court_room_no') AS gchd_court_room_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_court_hearing_dates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
