-- source: GIB.tq_gis.register_ri_values_cleaned  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prcode')    AS prcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyno') AS policyno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'endosno')  AS endosno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'polbatchno') AS polbatchno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'currency') AS currency,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trantype') AS trantype,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scl')       AS scl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trandate') AS trandate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'risk')     AS risk,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'si')        AS si,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grossprem') AS grossprem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grosscom')  AS grosscom,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'manprem')   AS manprem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mancom')    AS mancom,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'quotprem')  AS quotprem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'quotcom')   AS quotcom,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fstprem')   AS fstprem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fstcom')    AS fstcom,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'secprem')   AS secprem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'seccom')    AS seccom,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'facrprem')  AS facrprem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'facrcom')   AS facrcom,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'facrobprem') AS facrobprem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'facrobcom') AS facrobcom,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'register_ri_values_cleaned'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
