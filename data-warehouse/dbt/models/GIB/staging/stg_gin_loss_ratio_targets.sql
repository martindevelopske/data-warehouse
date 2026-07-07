-- source: GIB.tq_gis.gin_loss_ratio_targets  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lrt_code')  AS lrt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lrt_motor') AS lrt_motor,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lrt_non_motor') AS lrt_non_motor,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lrt_brn_code') AS lrt_brn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lrt_gby_code') AS lrt_gby_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_loss_ratio_targets'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
