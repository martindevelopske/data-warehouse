-- source: GIB.tq_gis.gin_tran_types_budgetbak  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gatb_code') AS gatb_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gatb_gbgt_code') AS gatb_gbgt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gatb_jan_amt') AS gatb_jan_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gatb_feb_amt') AS gatb_feb_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gatb_mar_amt') AS gatb_mar_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gatb_apr_amt') AS gatb_apr_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gatb_may_amt') AS gatb_may_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gatb_jun_amt') AS gatb_jun_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gatb_jul_amt') AS gatb_jul_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gatb_aug_amt') AS gatb_aug_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gatb_sep_amt') AS gatb_sep_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gatb_oct_amt') AS gatb_oct_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gatb_nov_amt') AS gatb_nov_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gatb_dec_amt') AS gatb_dec_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gatb_tran_type') AS gatb_tran_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_tran_types_budgetbak'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
