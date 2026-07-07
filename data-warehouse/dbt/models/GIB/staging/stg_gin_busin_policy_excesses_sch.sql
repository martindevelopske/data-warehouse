-- source: GIB.tq_gis.gin_busin_policy_excesses_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bepx_code') AS bepx_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bepx_pol_batch_no') AS bepx_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bepx_item') AS bepx_item,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bepx_excess') AS bepx_excess,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bepx_scl_code') AS bepx_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bepx_itemno') AS bepx_itemno,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_busin_policy_excesses_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
