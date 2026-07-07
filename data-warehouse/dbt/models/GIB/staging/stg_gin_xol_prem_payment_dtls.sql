-- source: GIB.tq_gis.gin_xol_prem_payment_dtls  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xppd_code') AS xppd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xppd_xpp_code') AS xppd_xpp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xppd_amount') AS xppd_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xppd_xolp_code') AS xppd_xolp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xppd_authorized') AS xppd_authorized,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xppd_authorized_by') AS xppd_authorized_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xppd_agnt_agent_code') AS xppd_agnt_agent_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xppd_authorized_date') AS xppd_authorized_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xppd_date') AS xppd_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xppd_xp_code') AS xppd_xp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xppd_rate') AS xppd_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xppd_cur_code') AS xppd_cur_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xppd_gl_account') AS xppd_gl_account,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xppd_cur_symbol') AS xppd_cur_symbol,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xppd_agn_name') AS xppd_agn_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xppd_drcr_no') AS xppd_drcr_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xppd_posted_by') AS xppd_posted_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xppd_prem_tax') AS xppd_prem_tax,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xppd_rein_tax') AS xppd_rein_tax,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xppd_net_payable') AS xppd_net_payable,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xppd_cur_new_rate') AS xppd_cur_new_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xppd_cur_new_code') AS xppd_cur_new_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_xol_prem_payment_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
