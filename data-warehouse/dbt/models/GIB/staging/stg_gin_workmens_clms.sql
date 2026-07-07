-- source: GIB.tq_gis.gin_workmens_clms  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'wrkc_cmb_claim_no') AS wrkc_cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wrkc_code') AS wrkc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wrkc_injury_desc') AS wrkc_injury_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wrkc_hospital_details') AS wrkc_hospital_details,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wrkc_wage_rate') AS wrkc_wage_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wrkc_free_fuel') AS wrkc_free_fuel,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wrkc_free_hse') AS wrkc_free_hse,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wrkc_free_rations') AS wrkc_free_rations,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wrkc_wage_bk') AS wrkc_wage_bk,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wrkc_drct_employ') AS wrkc_drct_employ,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wrkc_employ_date') AS wrkc_employ_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wrkc_sub_cont_name') AS wrkc_sub_cont_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wrkc_comp_ordinance') AS wrkc_comp_ordinance,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wrkc_machinery') AS wrkc_machinery,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wrkc_good_fencing') AS wrkc_good_fencing,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wrkc_pol_conditions') AS wrkc_pol_conditions,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wrkc_casual') AS wrkc_casual,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wrkc_apprentice') AS wrkc_apprentice,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wrkc_employee_period') AS wrkc_employee_period,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wrkc_natureof_duties') AS wrkc_natureof_duties,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wrkc_supervisor') AS wrkc_supervisor,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wrkc_disb_duration') AS wrkc_disb_duration,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wrkc_hosp_time') AS wrkc_hosp_time,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wrkc_legal_proceedings') AS wrkc_legal_proceedings,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_workmens_clms'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
