-- source: GIB.tq_gis.gin_xol_uw_cessions  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xoluc_code') AS xoluc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xoluc_ipu_code') AS xoluc_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xoluc_prrd_code') AS xoluc_prrd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xoluc_xas_code') AS xoluc_xas_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xoluc_xolvm_code') AS xoluc_xolvm_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xoluc_comp_own_amnt') AS xoluc_comp_own_amnt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xoluc_prem_rate') AS xoluc_prem_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xoluc_premium') AS xoluc_premium,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xoluc_cession_pct') AS xoluc_cession_pct,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xoluc_proft_comm_disc') AS xoluc_proft_comm_disc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xoluc_pol_batch_no') AS xoluc_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xoluc_ggt_trans_no') AS xoluc_ggt_trans_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xoluc_xolcg_code') AS xoluc_xolcg_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xoluc_xolor_code') AS xoluc_xolor_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xoluc_proft_comm_rate') AS xoluc_proft_comm_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xoluc_ceded_si') AS xoluc_ceded_si,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xoluc_cur_code') AS xoluc_cur_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xoluc_excess_si') AS xoluc_excess_si,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_xol_uw_cessions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
