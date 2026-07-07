-- source: GIB.tq_gis.gin_uw_pol_docs  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'upd_code')  AS upd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'upd_dd_code') AS upd_dd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'upd_dispatched') AS upd_dispatched,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'upd_pol_batch_no') AS upd_pol_batch_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_uw_pol_docs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
