-- source: GIB.tq_gis.gin_pol_med_fam_insured_limits  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmfil_code') AS pmfil_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmfil_pmcfd_code') AS pmfil_pmcfd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmfil_pol_batch_no') AS pmfil_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmfil_ipu_code') AS pmfil_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmfil_pil_code') AS pmfil_pil_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmfil_fam_size') AS pmfil_fam_size,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmfil_limit') AS pmfil_limit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pmfil_limit_type') AS pmfil_limit_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmfil_prem_amt') AS pmfil_prem_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmfil_si')  AS pmfil_si,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_pol_med_fam_insured_limits'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
