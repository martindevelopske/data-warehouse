-- source: GIB.tq_gis.gin_fid_gur_other_dtls  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fdg_code')  AS fdg_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fdg_fdg_code') AS fdg_fdg_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fdg_part_time') AS fdg_part_time,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fdg_prd_years') AS fdg_prd_years,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fdg_prev_address') AS fdg_prev_address,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fdg_security_req') AS fdg_security_req,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fdg_prems_paid_by') AS fdg_prems_paid_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fdg_other_income') AS fdg_other_income,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fdg_references') AS fdg_references,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fdg_refer_business') AS fdg_refer_business,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fdg_bankrupt') AS fdg_bankrupt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fdg_terminated') AS fdg_terminated,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fdg_agency_deprived') AS fdg_agency_deprived,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fdg_surety') AS fdg_surety,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fdg_debts_liabilities') AS fdg_debts_liabilities,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fdg_guarantee') AS fdg_guarantee,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fdg_maiden_name') AS fdg_maiden_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_fid_gur_other_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
