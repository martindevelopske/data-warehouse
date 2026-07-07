-- source: GIB.tq_gis.gin_pol_med_cat_family_details  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmcfd_code') AS pmcfd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmcfd_pol_batch_no') AS pmcfd_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmcfd_ipu_code') AS pmcfd_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmcfd_fam_size') AS pmcfd_fam_size,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmcfd_units') AS pmcfd_units,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmcfd_males') AS pmcfd_males,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmcfd_females') AS pmcfd_females,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmcfd_si')  AS pmcfd_si,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmcfd_prem_amt') AS pmcfd_prem_amt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_pol_med_cat_family_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
