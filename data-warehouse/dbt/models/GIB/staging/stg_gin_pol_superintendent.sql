-- source: GIB.tq_gis.gin_pol_superintendent  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'psurt_code') AS psurt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'psurt_spr_code') AS psurt_spr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'psurt_pol_batch_no') AS psurt_pol_batch_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_pol_superintendent'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
