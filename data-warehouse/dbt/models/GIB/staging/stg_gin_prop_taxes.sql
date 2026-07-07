-- source: GIB.tq_gis.gin_prop_taxes  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prtx_trac_scl_code') AS prtx_trac_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prtx_trac_trnt_code') AS prtx_trac_trnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prtx_alp_proposal_no') AS prtx_alp_proposal_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prtx_rate') AS prtx_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prtx_amount') AS prtx_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prtx_tl_lvl_code') AS prtx_tl_lvl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prtx_rate_type') AS prtx_rate_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prtx_rate_desc') AS prtx_rate_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prtx_original_prem_rate') AS prtx_original_prem_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prtx_rate_change_remarks') AS prtx_rate_change_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prtx_change_done_by') AS prtx_change_done_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_prop_taxes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
