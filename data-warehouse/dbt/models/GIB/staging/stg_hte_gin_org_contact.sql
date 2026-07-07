-- source: GIB.tq_gis.hte_gin_org_contact  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'orgc_code') AS orgc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_org_contact'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
