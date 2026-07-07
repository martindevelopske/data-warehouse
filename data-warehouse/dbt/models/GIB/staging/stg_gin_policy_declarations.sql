-- source: GIB.tq_gis.gin_policy_declarations  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poldc_code') AS poldc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'poldc_policy_no') AS poldc_policy_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poldc_decl_no') AS poldc_decl_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'poldc_decl_date') AS poldc_decl_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poldc_uw_yr') AS poldc_uw_yr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poldc_decl_amount') AS poldc_decl_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'poldc_authorised') AS poldc_authorised,
  JSONExtractString(if(op = 'd', before_data, after_data), 'poldc_authorised_date') AS poldc_authorised_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poldc_decl_batch_no') AS poldc_decl_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'poldc_authorised_by') AS poldc_authorised_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'poldc_prepared_by') AS poldc_prepared_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poldc_pol_debit') AS poldc_pol_debit,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_policy_declarations'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
