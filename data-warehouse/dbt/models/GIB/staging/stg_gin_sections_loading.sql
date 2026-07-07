-- source: GIB.tq_gis.gin_sections_loading  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsl_code')  AS gsl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsl_section_code') AS gsl_section_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsl_policy_no') AS gsl_policy_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsl_risk_code') AS gsl_risk_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsl_section_risk_id') AS gsl_section_risk_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsl_section_sht_desc') AS gsl_section_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsl_section_rate') AS gsl_section_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsl_section_value') AS gsl_section_value,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsl_section_premium') AS gsl_section_premium,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsl_loaded') AS gsl_loaded,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsl_remarks') AS gsl_remarks,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsl_batch_no') AS gsl_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsl_loaded_by') AS gsl_loaded_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsl_loaded_dt') AS gsl_loaded_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsl_last_validated_by') AS gsl_last_validated_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsl_last_validated_dt') AS gsl_last_validated_dt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsl_ipu_code') AS gsl_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsl_pil_code') AS gsl_pil_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsl_pol_batch_no') AS gsl_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsl_bind_code') AS gsl_bind_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsl_scl_code') AS gsl_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsl_sect_code') AS gsl_sect_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsl_sect_desc') AS gsl_sect_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_sections_loading'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
