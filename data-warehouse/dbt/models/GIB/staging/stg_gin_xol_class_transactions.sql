-- source: GIB.tq_gis.gin_xol_class_transactions  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolct_scl_code') AS xolct_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolct_xols_code') AS xolct_xols_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolct_xas_code') AS xolct_xas_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolct_xta_code') AS xolct_xta_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolct_min_deposit') AS xolct_min_deposit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolct_adjustment') AS xolct_adjustment,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolct_retained_prem') AS xolct_retained_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolct_paid_losses') AS xolct_paid_losses,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolct_rein_prem_tax') AS xolct_rein_prem_tax,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolct_prem_tax') AS xolct_prem_tax,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolct_fiscal_year') AS xolct_fiscal_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolct_actual_prem') AS xolct_actual_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolct_code') AS xolct_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xolct_authorized') AS xolct_authorized,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xolct_date') AS xolct_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_xol_class_transactions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
