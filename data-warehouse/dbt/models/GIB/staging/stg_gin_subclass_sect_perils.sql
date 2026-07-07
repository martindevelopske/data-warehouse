-- source: GIB.tq_gis.gin_subclass_sect_perils  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssp_code')  AS ssp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssp_per_code') AS ssp_per_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ssp_per_sht_desc') AS ssp_per_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssp_scl_code') AS ssp_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssp_sect_code') AS ssp_sect_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ssp_sect_sht_desc') AS ssp_sect_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ssp_peril_type') AS ssp_peril_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ssp_limit_type') AS ssp_limit_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssp_peril_limit') AS ssp_peril_limit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ssp_expire_on_claim') AS ssp_expire_on_claim,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssp_limit_multiplier') AS ssp_limit_multiplier,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ssp_limit_description') AS ssp_limit_description,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_subclass_sect_perils'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
