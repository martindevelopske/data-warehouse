-- source: GIB.tq_gis.gin_treaty_sliding_commission  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tscom_code') AS tscom_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tscom_range_from') AS tscom_range_from,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tscom_range_to') AS tscom_range_to,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tscom_comm_rate') AS tscom_comm_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tscom_rei_code') AS tscom_rei_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_treaty_sliding_commission'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
