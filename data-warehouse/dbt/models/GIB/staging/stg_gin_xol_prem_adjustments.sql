-- source: GIB.tq_gis.gin_xol_prem_adjustments  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpa_xols_code') AS xpa_xols_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpa_min_deposit') AS xpa_min_deposit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpa_adjustment') AS xpa_adjustment,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpa_retained_prem') AS xpa_retained_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpa_fiscal_year') AS xpa_fiscal_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpa_actual_prem') AS xpa_actual_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpa_period_prem') AS xpa_period_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpa_rate')  AS xpa_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpa_code')  AS xpa_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xpa_authorized') AS xpa_authorized,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xpa_auth_date') AS xpa_auth_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xpa_authorized_by') AS xpa_authorized_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xpa_date') AS xpa_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpa_xas_code') AS xpa_xas_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpa_scl_code') AS xpa_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpa_ggt_trans_no') AS xpa_ggt_trans_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpa_net_paid_claim') AS xpa_net_paid_claim,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpa_net_os_claim') AS xpa_net_os_claim,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpa_comp_adj_rate') AS xpa_comp_adj_rate,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_xol_prem_adjustments'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
