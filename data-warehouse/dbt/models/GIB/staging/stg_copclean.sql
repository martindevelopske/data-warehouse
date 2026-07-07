-- source: GIB.tq_gis.copclean  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cop_code')  AS cop_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'comm_date') AS comm_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'commdbt')   AS commdbt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'commrec')   AS commrec,
  JSONExtractString(if(op = 'd', before_data, after_data), 'commdbtref') AS commdbtref,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_acc')  AS agn_acc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'commamt')   AS commamt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'comdue')    AS comdue,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'copclean'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
