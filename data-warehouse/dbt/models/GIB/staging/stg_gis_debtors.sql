-- source: GIB.tq_gis.gis_debtors  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'gismonth') AS gismonth,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gisacc')   AS gisacc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gisrefno')  AS gisrefno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'transdate') AS transdate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gispolicyno') AS gispolicyno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gisprem')   AS gisprem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'giscomm')   AS giscomm,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'giswhtx')   AS giswhtx,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gissd')     AS gissd,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gistl')     AS gistl,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gisphfund') AS gisphfund,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gisextras') AS gisextras,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gisnetamt') AS gisnetamt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gisdrcrno') AS gisdrcrno,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gis_debtors'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
