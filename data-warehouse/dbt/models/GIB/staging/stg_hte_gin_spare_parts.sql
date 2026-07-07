-- source: GIB.tq_gis.hte_gin_spare_parts  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spt_code')  AS spt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spt_lower_limit') AS spt_lower_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spt_org_code') AS spt_org_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spt_upper_limit') AS spt_upper_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spt_vmod_code') AS spt_vmod_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spt_desc') AS spt_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_spare_parts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
