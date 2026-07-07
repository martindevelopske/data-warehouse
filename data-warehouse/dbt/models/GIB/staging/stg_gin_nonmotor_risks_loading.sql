-- source: GIB.tq_gis.gin_nonmotor_risks_loading  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'oldpolicy') AS oldpolicy,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tqpolicy') AS tqpolicy,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'subclass')  AS subclass,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insured')   AS insured,
  JSONExtractString(if(op = 'd', before_data, after_data), 'covertype') AS covertype,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'txnno')     AS txnno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'riskid')   AS riskid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'riskdescr') AS riskdescr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'coverfrom') AS coverfrom,
  JSONExtractString(if(op = 'd', before_data, after_data), 'coverto')  AS coverto,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'suminsured') AS suminsured,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'maxexposure') AS maxexposure,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grosspremium') AS grosspremium,
  JSONExtractString(if(op = 'd', before_data, after_data), 'risklocation') AS risklocation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'riskclass') AS riskclass,
  JSONExtractString(if(op = 'd', before_data, after_data), 'equakezone') AS equakezone,
  JSONExtractString(if(op = 'd', before_data, after_data), 'emlbasis') AS emlbasis,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'emlvalue')  AS emlvalue,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pollcode')  AS pollcode,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'code')      AS code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'load')     AS load,
  JSONExtractString(if(op = 'd', before_data, after_data), 'remarks')  AS remarks,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insuredcode') AS insuredcode,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclcode')   AS sclcode,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bindcode')  AS bindcode,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'covtcode')  AS covtcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'covtshtdesc') AS covtshtdesc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipucode')   AS ipucode,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'batchno')   AS batchno,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_nonmotor_risks_loading'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
