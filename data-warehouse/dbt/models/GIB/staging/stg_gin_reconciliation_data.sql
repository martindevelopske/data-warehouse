-- source: GIB.tq_gis.gin_reconciliation_data  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rcln_code') AS rcln_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rcln_agn_code') AS rcln_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rcln_tran_type') AS rcln_tran_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rcln_ref') AS rcln_ref,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rcln_other_ref') AS rcln_other_ref,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rcln_amount') AS rcln_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rcln_sd')   AS rcln_sd,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rcln_tl')   AS rcln_tl,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rcln_phfund') AS rcln_phfund,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rcln_net_amnt') AS rcln_net_amnt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rcln_comm') AS rcln_comm,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rcln_whtx') AS rcln_whtx,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rcln_reconcld') AS rcln_reconcld,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rcln_mtran_no') AS rcln_mtran_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rcln_import_dt') AS rcln_import_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rcln_duplicate') AS rcln_duplicate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rcln_tran_dt') AS rcln_tran_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rcln_policy_no') AS rcln_policy_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rcln_paid_amt') AS rcln_paid_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rcln_clnt_name') AS rcln_clnt_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_reconciliation_data'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
