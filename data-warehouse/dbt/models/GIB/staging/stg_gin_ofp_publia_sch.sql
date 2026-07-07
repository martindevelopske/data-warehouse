-- source: GIB.tq_gis.gin_ofp_publia_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ops_code')  AS ops_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ops_ipu_code') AS ops_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ops_liability_limit_amt') AS ops_liability_limit_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ops_limit_desc') AS ops_limit_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ops_one_prd_amt') AS ops_one_prd_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ops_itemno') AS ops_itemno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ops_qr_code') AS ops_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ops_qsr_code') AS ops_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ofp_publia_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
