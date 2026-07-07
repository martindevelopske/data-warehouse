-- source: GIB.tq_gis.gin_ofp_emplia_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oes_code')  AS oes_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oes_ipu_code') AS oes_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'oes_limt_amt') AS oes_limt_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'oes_limit_desc') AS oes_limit_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oes_qr_code') AS oes_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oes_qsr_code') AS oes_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ofp_emplia_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
