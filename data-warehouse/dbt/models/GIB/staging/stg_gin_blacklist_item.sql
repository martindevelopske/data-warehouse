-- source: GIB.tq_gis.gin_blacklist_item  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bi_code')   AS bi_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bi_blt_code') AS bi_blt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bi_desc')  AS bi_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'blt_reason') AS blt_reason,
  JSONExtractString(if(op = 'd', before_data, after_data), 'blt_wef')  AS blt_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'blt_wet')  AS blt_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'blt_created_by') AS blt_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'blt_created_date') AS blt_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'blt_updated_by') AS blt_updated_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'blt_updated_date') AS blt_updated_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bi_version') AS bi_version,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bi_organization_code') AS bi_organization_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_blacklist_item'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
