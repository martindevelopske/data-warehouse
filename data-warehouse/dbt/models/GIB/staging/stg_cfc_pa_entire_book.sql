-- source: GIB.tq_gis.cfc_pa_entire_book  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfcpolicy') AS cfcpolicy,
  JSONExtractString(if(op = 'd', before_data, after_data), 'surname')  AS surname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'othernames') AS othernames,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pobox')    AS pobox,
  JSONExtractString(if(op = 'd', before_data, after_data), 'town')     AS town,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inceptdt') AS inceptdt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paidto')   AS paidto,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paytyp')   AS paytyp,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'annualprem') AS annualprem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'semiannprem') AS semiannprem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrtlyprem') AS qrtlyprem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'si')        AS si,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'monthprem') AS monthprem,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cfcagency') AS cfcagency,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gispolicyno') AS gispolicyno,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'cfc_pa_entire_book'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
