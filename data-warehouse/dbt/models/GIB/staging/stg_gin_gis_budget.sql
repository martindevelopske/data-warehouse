-- source: GIB.tq_gis.gin_gis_budget  topic: GIB_tq_gis_reference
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
  JSONExtractString(if(op = 'd', before_data, after_data), 'gbgt_agent_type') AS gbgt_agent_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gbgt_cla_code') AS gbgt_cla_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gbgt_prg_code') AS gbgt_prg_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gbgt_gbt_code') AS gbgt_gbt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gbgt_gby_code') AS gbgt_gby_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_gis_budget'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
