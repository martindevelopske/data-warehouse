-- source: GIB.tq_gis.error_phfund  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'ptx_pol_batch_no') AS ptx_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'error')    AS error,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'error_phfund'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
