-- source: GIB.tq_gis.gin_print_policy  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prn_code')  AS prn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prn_head') AS prn_head,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prn_wording') AS prn_wording,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prn_sec_code') AS prn_sec_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_print_policy'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
