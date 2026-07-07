-- source: GIB.tq_gis.vehicle_details_tbl  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyno') AS policyno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'endorsementno') AS endorsementno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'subclass') AS subclass,
  JSONExtractString(if(op = 'd', before_data, after_data), 'insured')  AS insured,
  JSONExtractString(if(op = 'd', before_data, after_data), 'intermediary') AS intermediary,
  JSONExtractString(if(op = 'd', before_data, after_data), 'riskid')   AS riskid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'certno')   AS certno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'suminsured') AS suminsured,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'premium')   AS premium,
  JSONExtractString(if(op = 'd', before_data, after_data), 'effwet')   AS effwet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'effectivewef') AS effectivewef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'effectivewet') AS effectivewet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'covertype') AS covertype,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vehmake')  AS vehmake,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vehmodel') AS vehmodel,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clientpin') AS clientpin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'postaladdress') AS postaladdress,
  JSONExtractString(if(op = 'd', before_data, after_data), 'passportno') AS passportno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clientidno') AS clientidno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'chassis')  AS chassis,
  JSONExtractString(if(op = 'd', before_data, after_data), 'engine')   AS engine,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'vehicle_details_tbl'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
