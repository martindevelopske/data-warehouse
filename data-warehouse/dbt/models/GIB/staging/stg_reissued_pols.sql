-- source: GIB.tq_gis.reissued_pols  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyno') AS policyno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'endosno')  AS endosno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'batchno')   AS batchno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdt')      AS pdt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policydoc') AS policydoc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'checkdate') AS checkdate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rmk_code')  AS rmk_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rmrks')    AS rmrks,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'reissued_pols'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
