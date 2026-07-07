-- source: GIB.tq_gis.gin_comm_pymts_temp  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpt_code')  AS cpt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpt_agn_sht_desc') AS cpt_agn_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpt_agn_code') AS cpt_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpt_comm_amt') AS cpt_comm_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpt_whdtax_amt') AS cpt_whdtax_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpt_cr_mtran_no') AS cpt_cr_mtran_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpt_dr_mtran_no') AS cpt_dr_mtran_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpt_cr_ref_no') AS cpt_cr_ref_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpt_dr_ref_no') AS cpt_dr_ref_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpt_net_comm') AS cpt_net_comm,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_comm_pymts_temp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
