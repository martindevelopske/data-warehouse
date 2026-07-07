-- source: GIB.tq_gis.gin_temp_product_budgt  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpbgt_code') AS tpbgt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpbgt_pro_code') AS tpbgt_pro_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpbgt_scl_code') AS tpbgt_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpbgt_uwyr') AS tpbgt_uwyr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tpbgt_bt_code') AS tpbgt_bt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpbgt_brn_code') AS tpbgt_brn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpbgt_agn_code') AS tpbgt_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tpbgt_apprvd') AS tpbgt_apprvd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tpbgt_apprvd_by') AS tpbgt_apprvd_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpbgt_jan_amnt') AS tpbgt_jan_amnt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpbgt_feb_amnt') AS tpbgt_feb_amnt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpbgt_mrch_amnt') AS tpbgt_mrch_amnt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpbgt_aprl_amnt') AS tpbgt_aprl_amnt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpbgt_may_amnt') AS tpbgt_may_amnt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpbgt_june_amnt') AS tpbgt_june_amnt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpbgt_july_amnt') AS tpbgt_july_amnt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpbgt_aug_amnt') AS tpbgt_aug_amnt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpbgt_sept_amnt') AS tpbgt_sept_amnt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpbgt_oct_amnt') AS tpbgt_oct_amnt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpbgt_nov_amnt') AS tpbgt_nov_amnt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpbgt_dec_amnt') AS tpbgt_dec_amnt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_temp_product_budgt'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
