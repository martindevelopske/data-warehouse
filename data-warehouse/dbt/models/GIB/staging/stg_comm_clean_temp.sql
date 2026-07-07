-- source: GIB.tq_gis.comm_clean_temp  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtran_date') AS mtran_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_name') AS agn_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_net_amt') AS mtran_net_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtran_ref_no') AS mtran_ref_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_commission') AS mtran_commission,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_whtx') AS mtran_whtx,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_comm_payable') AS mtran_comm_payable,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_whtx_payable') AS mtran_whtx_payable,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_settlement') AS mtran_settlement,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_balance') AS mtran_balance,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_comm_paid') AS mtran_comm_paid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_no')  AS mtran_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cop_comm_amt1') AS cop_comm_amt1,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cop_whdtax_amt1') AS cop_whdtax_amt1,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cop_comm_amt2') AS cop_comm_amt2,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cop_whdtax_amt2') AS cop_whdtax_amt2,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'comm_clean_temp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
