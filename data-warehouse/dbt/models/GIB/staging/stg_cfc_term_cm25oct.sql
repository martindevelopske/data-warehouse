-- source: GIB.tq_gis.cfc_term_cm25oct  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'agtname')  AS agtname,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfcagtno')  AS cfcagtno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agtdotted') AS agtdotted,
  JSONExtractString(if(op = 'd', before_data, after_data), 'adv_date') AS adv_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'status')   AS status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'cfc_term_cm25oct'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
