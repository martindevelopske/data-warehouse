-- source: GIB.tq_gis.gin_pol_trans_installs  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ptins_code') AS ptins_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ptins_pol_batch_no') AS ptins_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ptins_install_no') AS ptins_install_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ptins_install_amnt') AS ptins_install_amnt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ptins_due_date') AS ptins_due_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ptins_mtran_no') AS ptins_mtran_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ptins_cleared') AS ptins_cleared,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ptins_cleared_date') AS ptins_cleared_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ptins_cleared_by') AS ptins_cleared_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ptins_coin_install_amnt') AS ptins_coin_install_amnt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ptins_mtran_ref_no') AS ptins_mtran_ref_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ptins_net_amt') AS ptins_net_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ptins_comm_amt') AS ptins_comm_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ptins_comm_paid') AS ptins_comm_paid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ptins_cr_mtran_no') AS ptins_cr_mtran_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ptins_interest_amt') AS ptins_interest_amt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_pol_trans_installs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
