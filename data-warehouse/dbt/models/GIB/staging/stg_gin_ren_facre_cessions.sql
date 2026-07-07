-- source: GIB.tq_gis.gin_ren_facre_cessions  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fc_code')   AS fc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fc_agnt_agent_code') AS fc_agnt_agent_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fc_amount') AS fc_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fc_wef')   AS fc_wef,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fc_ipu_code') AS fc_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fc_agent_sht_desc') AS fc_agent_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fc_rate')   AS fc_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fc_comm_rate') AS fc_comm_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fc_comm_amt') AS fc_comm_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fc_don_by') AS fc_don_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fc_dc_no') AS fc_dc_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fc_prem_amt') AS fc_prem_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fc_pol_batch_no') AS fc_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fc_uwyr')   AS fc_uwyr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fc_ggt_tran_no') AS fc_ggt_tran_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fc_tran_type') AS fc_tran_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ren_facre_cessions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
