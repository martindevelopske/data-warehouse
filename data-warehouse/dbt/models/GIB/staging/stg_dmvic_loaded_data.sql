-- source: GIB.tq_gis.dmvic_loaded_data  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'no')        AS no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'transaction_date') AS transaction_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'certificate') AS certificate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'company_name') AS company_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'intermediary') AS intermediary,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cancelled_by') AS cancelled_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cancellation_date') AS cancellation_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cancellation_reason') AS cancellation_reason,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'dmvic_loaded_data'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
