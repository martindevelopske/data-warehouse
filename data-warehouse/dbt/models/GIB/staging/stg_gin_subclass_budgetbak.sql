-- source: GIB.tq_gis.gin_subclass_budgetbak  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclbgt_code') AS sclbgt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclbgt_gbgt_code') AS sclbgt_gbgt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclbgt_scl_code') AS sclbgt_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclbgt_jan_amt') AS sclbgt_jan_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclbgt_feb_amt') AS sclbgt_feb_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclbgt_mar_amt') AS sclbgt_mar_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclbgt_apr_amt') AS sclbgt_apr_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclbgt_may_amt') AS sclbgt_may_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclbgt_jun_amt') AS sclbgt_jun_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclbgt_jul_amt') AS sclbgt_jul_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclbgt_aug_amt') AS sclbgt_aug_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclbgt_sep_amt') AS sclbgt_sep_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclbgt_oct_amt') AS sclbgt_oct_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclbgt_nov_amt') AS sclbgt_nov_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclbgt_dec_amt') AS sclbgt_dec_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclbgt_brn_code') AS sclbgt_brn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclbgt_uwyr') AS sclbgt_uwyr,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_subclass_budgetbak'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
