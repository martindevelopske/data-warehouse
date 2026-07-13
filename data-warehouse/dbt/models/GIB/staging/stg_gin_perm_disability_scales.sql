-- source: GIB.tq_gis.gin_perm_disability_scales  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pds_code')  AS pds_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pds_sht_desc') AS pds_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pds_injury_desc') AS pds_injury_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pds_injury_pct') AS pds_injury_pct,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pds_organization_code') AS pds_organization_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'glt_version') AS glt_version,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_perm_disability_scales'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
