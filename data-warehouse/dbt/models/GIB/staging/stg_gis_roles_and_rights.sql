-- source: GIB.tq_gis.gis_roles_and_rights  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'ins_deatils') AS ins_deatils,
  JSONExtractString(if(op = 'd', before_data, after_data), 'up_dated') AS up_dated,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gis_roles_and_rights'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
