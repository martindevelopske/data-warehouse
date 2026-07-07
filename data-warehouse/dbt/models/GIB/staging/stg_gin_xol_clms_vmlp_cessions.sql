-- source: GIB.tq_gis.gin_xol_clms_vmlp_cessions  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolvc_code') AS xolvc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xolvc_cmb_claim_no') AS xolvc_cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolvc_xoluc_code') AS xolvc_xoluc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolvc_ipu_code') AS xolvc_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolvc_prrd_code') AS xolvc_prrd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolvc_xas_code') AS xolvc_xas_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolvc_xolvm_code') AS xolvc_xolvm_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolvc_cession_pct') AS xolvc_cession_pct,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolvc_ceded_si') AS xolvc_ceded_si,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolvc_cur_code') AS xolvc_cur_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_xol_clms_vmlp_cessions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
