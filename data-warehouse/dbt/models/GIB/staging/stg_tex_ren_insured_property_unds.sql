-- source: GIB.tq_gis.tex_ren_insured_property_unds  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipu_code')  AS ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ipu_prorata') AS ipu_prorata,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipu_cover_days') AS ipu_cover_days,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipu_covt_code') AS ipu_covt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ipu_covt_sht_desc') AS ipu_covt_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ipu_wef')  AS ipu_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ipu_wet')  AS ipu_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ipu_pol_policy_no') AS ipu_pol_policy_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipu_tot_endos_prem_dif') AS ipu_tot_endos_prem_dif,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ipu_property_id') AS ipu_property_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipu_sec_scl_code') AS ipu_sec_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipu_tot_value') AS ipu_tot_value,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipu_pol_batch_no') AS ipu_pol_batch_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tex_ren_insured_property_unds'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
