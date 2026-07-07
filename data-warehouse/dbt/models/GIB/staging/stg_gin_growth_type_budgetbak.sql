-- source: GIB.tq_gis.gin_growth_type_budgetbak  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grwbgt_code') AS grwbgt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grwbgt_gbgt_code') AS grwbgt_gbgt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grwbgt_growth_type') AS grwbgt_growth_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grwbgt_jan_amt') AS grwbgt_jan_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grwbgt_feb_amt') AS grwbgt_feb_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grwbgt_mar_amt') AS grwbgt_mar_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grwbgt_apr_amt') AS grwbgt_apr_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grwbgt_may_amt') AS grwbgt_may_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grwbgt_jun_amt') AS grwbgt_jun_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grwbgt_jul_amt') AS grwbgt_jul_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grwbgt_aug_amt') AS grwbgt_aug_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grwbgt_sep_amt') AS grwbgt_sep_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grwbgt_oct_amt') AS grwbgt_oct_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grwbgt_nov_amt') AS grwbgt_nov_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grwbgt_dec_amt') AS grwbgt_dec_amt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_growth_type_budgetbak'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
