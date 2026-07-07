-- source: GIB.tq_gis.cfc_all_policies  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfcpolicy') AS cfcpolicy,
  JSONExtractString(if(op = 'd', before_data, after_data), 'surname')  AS surname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'othernames') AS othernames,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prp_sht_desc') AS prp_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pobox')    AS pobox,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prp_town') AS prp_town,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gender')   AS gender,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inceptdt') AS inceptdt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paidto')   AS paidto,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paytyp')   AS paytyp,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'annualprem') AS annualprem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'semiannprem') AS semiannprem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrtlyprem') AS qrtlyprem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'monthprem') AS monthprem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'si')        AS si,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agent')    AS agent,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plancode') AS plancode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'planname') AS planname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inload')   AS inload,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agtdotted') AS agtdotted,
  JSONExtractString(if(op = 'd', before_data, after_data), 'heripolno') AS heripolno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'heriagency') AS heriagency,
  JSONExtractString(if(op = 'd', before_data, after_data), 'heriotheragt') AS heriotheragt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'cfc_all_policies'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
