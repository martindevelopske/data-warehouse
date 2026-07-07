-- source: GIB.tq_gis.individual_insured_data_tbl  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdtc')     AS pdtc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyno') AS policyno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'uwyr')      AS uwyr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lastname') AS lastname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'othernames') AS othernames,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gender')   AS gender,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_pin') AS clnt_pin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'id_reg')   AS id_reg,
  JSONExtractString(if(op = 'd', before_data, after_data), 'passportno') AS passportno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dlno')     AS dlno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dob')      AS dob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dlfdte')   AS dlfdte,
  JSONExtractString(if(op = 'd', before_data, after_data), 'postadd')  AS postadd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'phyadd1')  AS phyadd1,
  JSONExtractString(if(op = 'd', before_data, after_data), 'phyadd2')  AS phyadd2,
  JSONExtractString(if(op = 'd', before_data, after_data), 'phyadd3')  AS phyadd3,
  JSONExtractString(if(op = 'd', before_data, after_data), 'telno')    AS telno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'emailadd') AS emailadd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'occupation') AS occupation,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'individual_insured_data_tbl'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
