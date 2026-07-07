-- source: GIB.tq_gis.gin_sector_budget  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sbgt_code') AS sbgt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sbgt_sec_code') AS sbgt_sec_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sbgt_gbgt_code') AS sbgt_gbgt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sbgt_jan_amt') AS sbgt_jan_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sbgt_feb_amt') AS sbgt_feb_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sbgt_mar_amt') AS sbgt_mar_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sbgt_apr_amt') AS sbgt_apr_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sbgt_may_amt') AS sbgt_may_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sbgt_jun_amt') AS sbgt_jun_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sbgt_jul_amt') AS sbgt_jul_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sbgt_aug_amt') AS sbgt_aug_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sbgt_sep_amt') AS sbgt_sep_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sbgt_oct_amt') AS sbgt_oct_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sbgt_nov_amt') AS sbgt_nov_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sbgt_dec_amt') AS sbgt_dec_amt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_sector_budget'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
