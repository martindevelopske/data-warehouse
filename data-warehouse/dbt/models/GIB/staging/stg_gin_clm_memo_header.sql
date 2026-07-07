-- source: GIB.tq_gis.gin_clm_memo_header  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clmemh_code') AS clmemh_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clmemh_clmemo_code') AS clmemh_clmemo_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clmemh_memo_code') AS clmemh_memo_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clmemh_memo_subject') AS clmemh_memo_subject,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clm_memo_header'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
