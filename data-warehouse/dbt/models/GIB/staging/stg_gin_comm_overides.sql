-- source: GIB.tq_gis.gin_comm_overides  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cov_code')  AS cov_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cov_act_code') AS cov_act_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cov_trans_no') AS cov_trans_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cov_comm_amt') AS cov_comm_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cov_whtx_amt') AS cov_whtx_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cov_date') AS cov_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cov_ranking') AS cov_ranking,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cov_osd_code') AS cov_osd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cov_parent_osd_code') AS cov_parent_osd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cov_drcr') AS cov_drcr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cov_ov_on_ov_rate') AS cov_ov_on_ov_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cov_ov_on_ov_amt') AS cov_ov_on_ov_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cov_ov_on_ov_whtx') AS cov_ov_on_ov_whtx,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cov_ov_agn_code') AS cov_ov_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cov_cur_code') AS cov_cur_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cov_cr_mtran_no') AS cov_cr_mtran_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cov_dr_mtran_no') AS cov_dr_mtran_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cov_brn_code') AS cov_brn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cov_dr_ref_no') AS cov_dr_ref_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cov_cr_ref_no') AS cov_cr_ref_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cov_ov_rate') AS cov_ov_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cov_agn_code') AS cov_agn_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_comm_overides'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
