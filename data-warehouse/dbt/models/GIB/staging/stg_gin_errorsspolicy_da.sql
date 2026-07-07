-- source: GIB.tq_gis.gin_errorsspolicy_da  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_lvl')  AS pol_lvl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_current_policy_n') AS pol_current_policy_n,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_current_branch_c') AS pol_current_branch_c,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_current_class_co') AS pol_current_class_co,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_u_w_year') AS pol_u_w_year,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_current_serial_n') AS pol_current_serial_n,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_current_client_c') AS pol_current_client_c,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_details') AS pol_details,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_agency') AS pol_agency,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_from') AS pol_from,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_to')   AS pol_to,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_renewal_date') AS pol_renewal_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_stamp_duty') AS pol_stamp_duty,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_training_levy') AS pol_training_levy,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_phcf') AS pol_phcf,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_sum_insured') AS pol_sum_insured,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_premium') AS pol_premium,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_name_of_insured') AS pol_name_of_insured,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_status') AS pol_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_new_branch_code') AS pol_new_branch_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_new_class_code') AS pol_new_class_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_new_serial_no') AS pol_new_serial_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_year_date_format') AS pol_year_date_format,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_new_policy_no') AS pol_new_policy_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_errorsspolicy_da'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
