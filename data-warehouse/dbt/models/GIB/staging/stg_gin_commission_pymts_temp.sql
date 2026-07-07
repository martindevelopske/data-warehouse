-- source: GIB.tq_gis.gin_commission_pymts_temp  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'copt_date') AS copt_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'copt_dr_ref_no') AS copt_dr_ref_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'copt_cr_ref_no') AS copt_cr_ref_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'copt_comm_amt') AS copt_comm_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'copt_whdtax_amt') AS copt_whdtax_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'copt_net_comm') AS copt_net_comm,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_commission_pymts_temp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
