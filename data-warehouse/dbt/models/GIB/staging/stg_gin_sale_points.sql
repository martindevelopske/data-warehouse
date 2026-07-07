-- source: GIB.tq_gis.gin_sale_points  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsp_code')  AS gsp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsp_name') AS gsp_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsp_location') AS gsp_location,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsp_contact_person') AS gsp_contact_person,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsp_address') AS gsp_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsp_tel_no') AS gsp_tel_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsp_status') AS gsp_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_sale_points'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
