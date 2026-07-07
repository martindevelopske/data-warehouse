-- source: GIB.tq_gis.gin_admin_fee_policies  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'afp_code')  AS afp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'afp_adf_code') AS afp_adf_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'afp_pol_policy_no') AS afp_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'afp_date') AS afp_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'afp_created_by') AS afp_created_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'afp_pol_batch_no') AS afp_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'afp_scl_code') AS afp_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'afp_share_amt_type') AS afp_share_amt_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'afp_share_value') AS afp_share_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'afp_retention_amt_type') AS afp_retention_amt_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'afp_retention_value') AS afp_retention_value,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'afp_share_amt') AS afp_share_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'afp_quote_no') AS afp_quote_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_admin_fee_policies'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
