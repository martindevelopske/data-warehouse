-- source: GIB.tq_gis.temp_marine_sections  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tms_prr_code') AS tms_prr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sect_code') AS sect_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scl_code')  AS scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bind_code') AS bind_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'class')    AS class,
  JSONExtractString(if(op = 'd', before_data, after_data), 'binder')   AS binder,
  JSONExtractString(if(op = 'd', before_data, after_data), 'secton')   AS secton,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rate')      AS rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rate_desc') AS rate_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'div_factor') AS div_factor,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rate_type') AS rate_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eff_from') AS eff_from,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eff_to')   AS eff_to,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'range_from') AS range_from,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'range_to')  AS range_to,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'min_prem')  AS min_prem,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prorata')  AS prorata,
  JSONExtractString(if(op = 'd', before_data, after_data), 'deleted')  AS deleted,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'temp_marine_sections'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
