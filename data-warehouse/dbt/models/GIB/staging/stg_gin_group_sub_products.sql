-- source: GIB.tq_gis.gin_group_sub_products  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsp_code')  AS gsp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsp_name') AS gsp_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsp_wprodc_code') AS gsp_wprodc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsp_currency') AS gsp_currency,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_group_sub_products'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
