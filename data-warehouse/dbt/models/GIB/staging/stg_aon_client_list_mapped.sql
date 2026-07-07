-- source: GIB.tq_gis.aon_client_list_mapped  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'aonclientcode') AS aonclientcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'shortname') AS shortname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fullname') AS fullname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'postbox')  AS postbox,
  JSONExtractString(if(op = 'd', before_data, after_data), 'postcode') AS postcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'city')     AS city,
  JSONExtractString(if(op = 'd', before_data, after_data), 'country')  AS country,
  JSONExtractString(if(op = 'd', before_data, after_data), 'phoneno')  AS phoneno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'faxno')    AS faxno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cellphone') AS cellphone,
  JSONExtractString(if(op = 'd', before_data, after_data), 'email')    AS email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'haiipolicy') AS haiipolicy,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'aon_client_list_mapped'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
