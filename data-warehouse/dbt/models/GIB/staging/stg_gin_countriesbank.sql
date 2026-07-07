-- source: GIB.tq_gis.gin_countriesbank  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cou_code')  AS cou_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cou_name') AS cou_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cou_base_curr') AS cou_base_curr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cou_sht_desc') AS cou_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_countriesbank'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
