-- source: GIB.tq_gis.gin_ofp_money_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oms_code')  AS oms_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oms_ipu_code') AS oms_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'oms_limit_desc') AS oms_limit_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'oms_limit_amt') AS oms_limit_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oms_itemno') AS oms_itemno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oms_qr_code') AS oms_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oms_qsr_code') AS oms_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ofp_money_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
