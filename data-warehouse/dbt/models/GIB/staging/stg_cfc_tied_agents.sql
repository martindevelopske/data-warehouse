-- source: GIB.tq_gis.cfc_tied_agents  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfcagtno')  AS cfcagtno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agtname')  AS agtname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dottedagtno') AS dottedagtno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'adv_date') AS adv_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'adv_status') AS adv_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'status')   AS status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'status_date') AS status_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'old_cfcagtno') AS old_cfcagtno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfc_agency') AS cfc_agency,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'cfc_tied_agents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
