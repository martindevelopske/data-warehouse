-- source: GIB.tq_gis.do_mapping_agency  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'codeye')   AS codeye,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbf_code')  AS bbf_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbf_agency_code') AS bbf_agency_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbf_agnt_code') AS bbf_agnt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'do_mapping_agency'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
