-- source: GIB.tq_gis.gin_emp_liab_comm_sch2  topic: GIB_tq_gis_medium
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'els_code')  AS els_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'els_ipu_code') AS els_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'els_occupation') AS els_occupation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'els_no_emp') AS els_no_emp,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'els_est_tot_sal') AS els_est_tot_sal,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'els_itemno') AS els_itemno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'els_elc_code') AS els_elc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'els_qr_code') AS els_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'els_qsr_code') AS els_qsr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'els_no_of_per_covrd') AS els_no_of_per_covrd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'els_dob')  AS els_dob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'els_job_description') AS els_job_description,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'els_ins_age') AS els_ins_age,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_medium
WHERE source_table = 'gin_emp_liab_comm_sch2'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
