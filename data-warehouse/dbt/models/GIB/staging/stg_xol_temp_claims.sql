-- source: GIB.tq_gis.xol_temp_claims  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpv_cmb_claim_no') AS cpv_cmb_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmb_uw_year') AS cmb_uw_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmb_scl_code') AS cmb_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trnscnt')   AS trnscnt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpv_amount') AS cpv_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpv_comp_retention') AS cpv_comp_retention,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clmr_amount') AS clmr_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'net_paid')  AS net_paid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xols_deductible_limit') AS xols_deductible_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'expected_xol') AS expected_xol,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpv_xol_amount') AS cpv_xol_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clmr_xol_amount') AS clmr_xol_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xol_diffrence') AS xol_diffrence,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'xol_temp_claims'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
