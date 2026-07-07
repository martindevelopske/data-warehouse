-- source: GIB.tq_gis.gin_account_budget  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'abgt_code') AS abgt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'abgt_gbgt_code') AS abgt_gbgt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'abgt_jan_amt') AS abgt_jan_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'abgt_feb_amt') AS abgt_feb_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'abgt_mar_amt') AS abgt_mar_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'abgt_apr_amt') AS abgt_apr_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'abgt_may_amt') AS abgt_may_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'abgt_jun_amt') AS abgt_jun_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'abgt_jul_amt') AS abgt_jul_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'abgt_aug_amt') AS abgt_aug_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'abgt_sep_amt') AS abgt_sep_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'abgt_oct_amt') AS abgt_oct_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'abgt_nov_amt') AS abgt_nov_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'abgt_dec_amt') AS abgt_dec_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'abgt_agn_code') AS abgt_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'abgt_gby_code') AS abgt_gby_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'abgt_gbt_code') AS abgt_gbt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_account_budget'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
