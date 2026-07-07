-- source: GIB.tq_gis.load_dates  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poll_code') AS poll_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'poll_old_policy_no') AS poll_old_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'poll_cover_from') AS poll_cover_from,
  JSONExtractString(if(op = 'd', before_data, after_data), 'poll_cover_to') AS poll_cover_to,
  JSONExtractString(if(op = 'd', before_data, after_data), 'poll_renewal_date') AS poll_renewal_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'poll_new_policy_no') AS poll_new_policy_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'load_dates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
