-- source: GIB.tq_gis.gin_multi_agn_tbl  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mat_code')  AS mat_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mat_agn_code') AS mat_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mat_pol_batch_no') AS mat_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mat_com_date') AS mat_com_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mat_comm_balance') AS mat_comm_balance,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mat_comm_net_amt') AS mat_comm_net_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mat_comm_settlement') AS mat_comm_settlement,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mat_comm_agn_lvl') AS mat_comm_agn_lvl,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mat_comm_perc') AS mat_comm_perc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mat_comm_whtax') AS mat_comm_whtax,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mat_comm_amt') AS mat_comm_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mat_cop_code') AS mat_cop_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_multi_agn_tbl'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
