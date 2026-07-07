-- source: GIB.tq_gis.load_clm_scl  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_cmb_pol_batch_no') AS a_cmb_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_cmb_scl_code') AS a_cmb_scl_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'load_clm_scl'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
