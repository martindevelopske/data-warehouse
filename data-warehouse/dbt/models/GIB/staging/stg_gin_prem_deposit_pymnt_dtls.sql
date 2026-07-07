-- source: GIB.tq_gis.gin_prem_deposit_pymnt_dtls  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdp_code')  AS pdp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdp_adf_code') AS pdp_adf_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdp_afp_code') AS pdp_afp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdp_amount') AS pdp_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdp_agnt_agent_code') AS pdp_agnt_agent_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdp_date') AS pdp_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdp_trpa_code') AS pdp_trpa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdp_rate')  AS pdp_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdp_gl_account') AS pdp_gl_account,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdp_cur_code') AS pdp_cur_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdp_cur_symbol') AS pdp_cur_symbol,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdp_posted_by') AS pdp_posted_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdp_drcr_no') AS pdp_drcr_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdp_authorized') AS pdp_authorized,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdp_authorized_by') AS pdp_authorized_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdp_authorized_date') AS pdp_authorized_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdp_settlement') AS pdp_settlement,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdp_balance') AS pdp_balance,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdp_net_amt') AS pdp_net_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdp_comm_amt') AS pdp_comm_amt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_prem_deposit_pymnt_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
