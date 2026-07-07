-- source: GIB.tq_gis.v_policies_data_tbl  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'rskrg_pol_ren_endos_no') AS rskrg_pol_ren_endos_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rskrg_scl_code') AS rskrg_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'effwet')   AS effwet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ipu_eff_wef') AS ipu_eff_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ipu_eff_wet') AS ipu_eff_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ipuproperty') AS ipuproperty,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ipu_covt_sht_desc') AS ipu_covt_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vehiclemake') AS vehiclemake,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vehiclemodel') AS vehiclemodel,
  JSONExtractString(if(op = 'd', before_data, after_data), 'insured')  AS insured,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyno') AS policyno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'certno')   AS certno,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'v_policies_data_tbl'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
