-- source: GIB.tq_gis.gin_ofp_glass_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ogs_code')  AS ogs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ogs_ipu_code') AS ogs_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ogs_limit_amt') AS ogs_limit_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ogs_limit_desc') AS ogs_limit_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ogs_itemno') AS ogs_itemno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ogs_qr_code') AS ogs_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ogs_qsr_code') AS ogs_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ofp_glass_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
