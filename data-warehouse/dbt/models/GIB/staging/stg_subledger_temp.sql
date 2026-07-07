-- source: GIB.tq_gis.subledger_temp  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'month1')   AS month1,
  JSONExtractString(if(op = 'd', before_data, after_data), 'year1')    AS year1,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtran_control_acc') AS mtran_control_acc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'account_type') AS account_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_client_code') AS mtran_client_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'open_bal')  AS open_bal,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'net_cr_amt') AS net_cr_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'net_dr_amt') AS net_dr_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'net_activity') AS net_activity,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'closing_bal') AS closing_bal,
  JSONExtractString(if(op = 'd', before_data, after_data), 'closing_date') AS closing_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'subledger_temp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
