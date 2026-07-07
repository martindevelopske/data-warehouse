-- source: GIB.tq_gis.tex_license_details  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ld_code')   AS ld_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ld_date_created') AS ld_date_created,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ld_wef')   AS ld_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ld_wet')   AS ld_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ld_license_number') AS ld_license_number,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agent_id')  AS agent_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tex_license_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
