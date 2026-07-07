-- source: GIB.tq_gis.gin_product_report_groups  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prgs_code') AS prgs_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prgs_description') AS prgs_description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prgs_sht_desc') AS prgs_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prgs_organization_code') AS prgs_organization_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_product_report_groups'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
