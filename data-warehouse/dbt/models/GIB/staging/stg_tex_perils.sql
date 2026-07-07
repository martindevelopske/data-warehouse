-- source: GIB.tq_gis.tex_perils  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prl_id')    AS prl_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prl_description') AS prl_description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prl_code') AS prl_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tex_perils'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
