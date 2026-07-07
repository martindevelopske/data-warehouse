-- source: GIB.tq_gis.gin_rev_prod_target_budgets  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rptb_code') AS rptb_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rptb_amount') AS rptb_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rptb_brn_code') AS rptb_brn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rptb_gby_code') AS rptb_gby_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rptb_rate') AS rptb_rate,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_rev_prod_target_budgets'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
