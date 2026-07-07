-- source: GIB.tq_gis.gin_cont_plant_mach  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'copm_code') AS copm_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'copm_ipu_code') AS copm_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'copm_plant_insured') AS copm_plant_insured,
  JSONExtractString(if(op = 'd', before_data, after_data), 'copm_exposed_hazards') AS copm_exposed_hazards,
  JSONExtractString(if(op = 'd', before_data, after_data), 'copm_extra_charges') AS copm_extra_charges,
  JSONExtractString(if(op = 'd', before_data, after_data), 'copm_inland_transport') AS copm_inland_transport,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'copm_qr_code') AS copm_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'copm_qsr_code') AS copm_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_cont_plant_mach'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
