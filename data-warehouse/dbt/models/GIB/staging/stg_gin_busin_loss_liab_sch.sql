-- source: GIB.tq_gis.gin_busin_loss_liab_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bll_code')  AS bll_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bll_ipu_code') AS bll_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bll_limit') AS bll_limit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bll_limit_amt') AS bll_limit_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bll_qr_code') AS bll_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bll_qsr_code') AS bll_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_busin_loss_liab_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
