-- source: GIB.tq_gis.hte_gin_blacklist_item  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bi_blt_code') AS bi_blt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bi_code')   AS bi_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bi_organization_code') AS bi_organization_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'blt_wef')  AS blt_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'blt_wet')  AS blt_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bi_version') AS bi_version,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bi_desc')  AS bi_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'blt_reason') AS blt_reason,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_blacklist_item'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
