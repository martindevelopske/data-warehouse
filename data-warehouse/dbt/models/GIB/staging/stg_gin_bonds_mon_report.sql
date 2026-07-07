-- source: GIB.tq_gis.gin_bonds_mon_report  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'br_code')   AS br_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'br_policy_no') AS br_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'br_date')  AS br_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'br_description') AS br_description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'br_monitored_by') AS br_monitored_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'br_bm_code') AS br_bm_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_bonds_mon_report'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
