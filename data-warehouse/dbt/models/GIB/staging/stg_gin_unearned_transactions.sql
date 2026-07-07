-- source: GIB.tq_gis.gin_unearned_transactions  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'utrans_code') AS utrans_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'utrans_year') AS utrans_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'utrans_month') AS utrans_month,
  JSONExtractString(if(op = 'd', before_data, after_data), 'utrans_prepared_by') AS utrans_prepared_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'utrans_prepared_date') AS utrans_prepared_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'utrans_authorized_date') AS utrans_authorized_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'utrans_authorized_by') AS utrans_authorized_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'utrans_authorized') AS utrans_authorized,
  JSONExtractString(if(op = 'd', before_data, after_data), 'utrans_itb_code') AS utrans_itb_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_unearned_transactions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
