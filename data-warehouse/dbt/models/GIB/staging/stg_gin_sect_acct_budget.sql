-- source: GIB.tq_gis.gin_sect_acct_budget  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sagt_code') AS sagt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sagt_sbgt_code') AS sagt_sbgt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sagt_abgt_code') AS sagt_abgt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sagt_jan_amt') AS sagt_jan_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sagt_feb_amt') AS sagt_feb_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sagt_mar_amt') AS sagt_mar_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sagt_apr_amt') AS sagt_apr_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sagt_may_amt') AS sagt_may_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sagt_jun_amt') AS sagt_jun_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sagt_jul_amt') AS sagt_jul_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sagt_aug_amt') AS sagt_aug_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sagt_sep_amt') AS sagt_sep_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sagt_oct_amt') AS sagt_oct_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sagt_nov_amt') AS sagt_nov_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sagt_dec_amt') AS sagt_dec_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sagt_gbtt_tran_type') AS sagt_gbtt_tran_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sagt_gby_code') AS sagt_gby_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sagt_gbt_code') AS sagt_gbt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_sect_acct_budget'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
