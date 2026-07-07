-- source: GIB.tq_gis.gin_gis_budgetbak  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gbgt_code') AS gbgt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gbgt_bt_code') AS gbgt_bt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gbgt_uwyr') AS gbgt_uwyr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clp_code')  AS clp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gbgt_pro_code') AS gbgt_pro_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gbgt_scl_code') AS gbgt_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gbgt_act_code') AS gbgt_act_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gbgt_brn_code') AS gbgt_brn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gbgt_jan_amt') AS gbgt_jan_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gbgt_feb_amt') AS gbgt_feb_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gbgt_mar_amt') AS gbgt_mar_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gbgt_apr_amt') AS gbgt_apr_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gbgt_may_amt') AS gbgt_may_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gbgt_jun_amt') AS gbgt_jun_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gbgt_jul_amt') AS gbgt_jul_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gbgt_aug_amt') AS gbgt_aug_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gbgt_sep_amt') AS gbgt_sep_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gbgt_oct_amt') AS gbgt_oct_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gbgt_nov_amt') AS gbgt_nov_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gbgt_dec_amt') AS gbgt_dec_amt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_gis_budgetbak'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
