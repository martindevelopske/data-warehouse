-- source: GIB.tq_gis.tqc_agency_systems20190304  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'asys_sys_code') AS asys_sys_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'asys_agn_code') AS asys_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'asys_wef') AS asys_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'asys_wet') AS asys_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'asys_comment') AS asys_comment,
  JSONExtractString(if(op = 'd', before_data, after_data), 'asys_osd_code') AS asys_osd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'asys_osd_id') AS asys_osd_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'asys_agn_sht_desc') AS asys_agn_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tqc_agency_systems20190304'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
