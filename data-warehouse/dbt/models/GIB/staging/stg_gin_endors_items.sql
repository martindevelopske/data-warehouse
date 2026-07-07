-- source: GIB.tq_gis.gin_endors_items  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ei_pol_batch_no') AS ei_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ei_desc')  AS ei_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ei_desc1') AS ei_desc1,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ei_desc2') AS ei_desc2,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ei_sum_insured') AS ei_sum_insured,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_endors_items'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
