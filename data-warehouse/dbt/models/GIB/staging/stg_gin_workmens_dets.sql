-- source: GIB.tq_gis.gin_workmens_dets  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'wod_emp_desc') AS wod_emp_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wod_nof_emp') AS wod_nof_emp,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wod_cash')  AS wod_cash,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wod_oth_allowance') AS wod_oth_allowance,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wod_mille_rate') AS wod_mille_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wod_premium') AS wod_premium,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wod_classfication_no') AS wod_classfication_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wod_nof_acc') AS wod_nof_acc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wod_wage_paid') AS wod_wage_paid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wod_claims_paid') AS wod_claims_paid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wod_nof_clm_paid') AS wod_nof_clm_paid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wod_claims_os') AS wod_claims_os,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wod_nof_claim_os') AS wod_nof_claim_os,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wod_year')  AS wod_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wod_liab_limit') AS wod_liab_limit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wod_limit_type') AS wod_limit_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wod_ipp_code') AS wod_ipp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wod_ipu_code') AS wod_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wod_code')  AS wod_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_workmens_dets'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
