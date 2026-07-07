-- source: GIB.tq_gis.hte_gin_endorsement_dets  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'end_code')  AS end_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'end_organization_code') AS end_organization_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'end_version') AS end_version,
  JSONExtractString(if(op = 'd', before_data, after_data), 'end_details') AS end_details,
  JSONExtractString(if(op = 'd', before_data, after_data), 'end_rmk_level') AS end_rmk_level,
  JSONExtractString(if(op = 'd', before_data, after_data), 'end_sht_desc') AS end_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_endorsement_dets'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
