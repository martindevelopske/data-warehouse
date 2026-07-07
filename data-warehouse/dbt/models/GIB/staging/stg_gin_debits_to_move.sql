-- source: GIB.tq_gis.gin_debits_to_move  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_drcr_no') AS pol_drcr_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'date_to_move_to') AS date_to_move_to,
  JSONExtractString(if(op = 'd', before_data, after_data), 'original_date') AS original_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'moved')    AS moved,
  JSONExtractString(if(op = 'd', before_data, after_data), 'remarks')  AS remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'processng_dt') AS processng_dt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_debits_to_move'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
