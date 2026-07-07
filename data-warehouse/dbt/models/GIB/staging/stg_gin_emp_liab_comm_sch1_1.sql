-- source: GIB.tq_gis.gin_emp_liab_comm_sch1_1  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'elc_code')  AS elc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'elc_pol_batch_no') AS elc_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'elc_geog') AS elc_geog,
  JSONExtractString(if(op = 'd', before_data, after_data), 'elc_person_lim_liability') AS elc_person_lim_liability,
  JSONExtractString(if(op = 'd', before_data, after_data), 'elc_occur_lim_liability') AS elc_occur_lim_liability,
  JSONExtractString(if(op = 'd', before_data, after_data), 'elc_yr_lim_liability') AS elc_yr_lim_liability,
  JSONExtractString(if(op = 'd', before_data, after_data), 'elc_deductibles') AS elc_deductibles,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'elc_ipu_code') AS elc_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'elc_category') AS elc_category,
  JSONExtractString(if(op = 'd', before_data, after_data), 'elc_deductible_yn') AS elc_deductible_yn,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'elc_itemno') AS elc_itemno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'elc_qr_code') AS elc_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'elc_qsr_code') AS elc_qsr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'elc_compens_specified') AS elc_compens_specified,
  JSONExtractString(if(op = 'd', before_data, after_data), 'elc_compens_unspecified') AS elc_compens_unspecified,
  JSONExtractString(if(op = 'd', before_data, after_data), 'elc_subcontr') AS elc_subcontr,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_emp_liab_comm_sch1_1'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
