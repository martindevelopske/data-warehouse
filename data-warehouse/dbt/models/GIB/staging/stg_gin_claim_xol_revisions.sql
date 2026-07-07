-- source: GIB.tq_gis.gin_claim_xol_revisions  topic: GIB_tq_gis_high
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxr_code')  AS cxr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxr_eve_code') AS cxr_eve_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cxr_date') AS cxr_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cxr_claim_no') AS cxr_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxr_ggt_trans_no') AS cxr_ggt_trans_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxr_amount') AS cxr_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxr_change_amount') AS cxr_change_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxr_claim_year') AS cxr_claim_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxr_gross_comp_ret_amount') AS cxr_gross_comp_ret_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cxr_authorized') AS cxr_authorized,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cxr_authorized_by') AS cxr_authorized_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxr_scl_code') AS cxr_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cxr_authorized_date') AS cxr_authorized_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxr_cur_code') AS cxr_cur_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cxr_recomputed') AS cxr_recomputed,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_high
WHERE source_table = 'gin_claim_xol_revisions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
