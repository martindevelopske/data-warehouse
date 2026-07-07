-- source: GIB.tq_gis.hte_gin_gis_usrlvl_budget  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gusb_apr_amt') AS gusb_apr_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gusb_aug_amt') AS gusb_aug_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gusb_brn_code') AS gusb_brn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gusb_clnty_code') AS gusb_clnty_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gusb_code') AS gusb_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gusb_dec_amt') AS gusb_dec_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gusb_feb_amt') AS gusb_feb_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gusb_jan_amt') AS gusb_jan_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gusb_jul_amt') AS gusb_jul_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gusb_jun_amt') AS gusb_jun_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gusb_mar_amt') AS gusb_mar_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gusb_may_amt') AS gusb_may_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gusb_nov_amt') AS gusb_nov_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gusb_oct_amt') AS gusb_oct_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gusb_organization_code') AS gusb_organization_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gusb_prgs_code') AS gusb_prgs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gusb_pro_code') AS gusb_pro_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gusb_sep_amt') AS gusb_sep_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gusb_usr_code') AS gusb_usr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gusb_uw_yr') AS gusb_uw_yr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_gis_usrlvl_budget'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
