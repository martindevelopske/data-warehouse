-- source: GIB.tq_gis.gin_sub_class_pol_docs  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scpd_code') AS scpd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'scpd_name') AS scpd_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scpd_clp_code') AS scpd_clp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'scpd_default') AS scpd_default,
  JSONExtractString(if(op = 'd', before_data, after_data), 'scpd_wef') AS scpd_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'scpd_wet') AS scpd_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'scpd_schl_precedence') AS scpd_schl_precedence,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_sub_class_pol_docs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
