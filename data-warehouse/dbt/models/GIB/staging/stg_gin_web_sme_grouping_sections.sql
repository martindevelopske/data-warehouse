-- source: GIB.tq_gis.gin_web_sme_grouping_sections  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gwsgs_code') AS gwsgs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gwsgs_grp_code') AS gwsgs_grp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gwsgs_sect_code') AS gwsgs_sect_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_sme_grouping_sections'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
