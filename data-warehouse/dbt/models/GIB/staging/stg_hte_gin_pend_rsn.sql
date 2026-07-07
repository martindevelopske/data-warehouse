-- source: GIB.tq_gis.hte_gin_pend_rsn  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prs_code')  AS prs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prs_organization_code') AS prs_organization_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prs_version') AS prs_version,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'glt_version') AS glt_version,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prs_desc') AS prs_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prs_lvl')  AS prs_lvl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prs_rst_sht_desc') AS prs_rst_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prs_sht_desc') AS prs_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prs_type') AS prs_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_pend_rsn'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
