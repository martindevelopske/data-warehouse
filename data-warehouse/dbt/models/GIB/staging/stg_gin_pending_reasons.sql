-- source: GIB.tq_gis.gin_pending_reasons  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gppr_code') AS gppr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gppr_desc') AS gppr_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gppr_pol_batch_no') AS gppr_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gppr_prfp_code') AS gppr_prfp_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_pending_reasons'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
