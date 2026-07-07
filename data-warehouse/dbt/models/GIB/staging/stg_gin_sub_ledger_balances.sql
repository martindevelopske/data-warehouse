-- source: GIB.tq_gis.gin_sub_ledger_balances  topic: GIB_tq_gis_medium
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sglb_code') AS sglb_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sglb_client_code') AS sglb_client_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sglb_control_acc') AS sglb_control_acc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sglb_client_type') AS sglb_client_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sglb_month') AS sglb_month,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sglb_year') AS sglb_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sglb_cur_code') AS sglb_cur_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sglb_open_bal') AS sglb_open_bal,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sglb_net_cr_amt') AS sglb_net_cr_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sglb_net_dr_amt') AS sglb_net_dr_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sglb_net_activity') AS sglb_net_activity,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sglb_closing_bal') AS sglb_closing_bal,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sglb_balance') AS sglb_balance,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sglb_amount') AS sglb_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sglb_date') AS sglb_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_medium
WHERE source_table = 'gin_sub_ledger_balances'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
