-- source: GIB.tq_gis.pmu_tz_clms  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'country')  AS country,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdt')      AS pdt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'claimnumber') AS claimnumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policy')   AS policy,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clientac') AS clientac,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agency')   AS agency,
  JSONExtractString(if(op = 'd', before_data, after_data), 'year')     AS year,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lossdte')  AS lossdte,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grsamt')    AS grsamt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'facex')     AS facex,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qst')       AS qst,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fsplus')    AS fsplus,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'snsplus')   AS snsplus,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'thdsplus')  AS thdsplus,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'facri')     AS facri,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'own')       AS own,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'totpdtd')   AS totpdtd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'advdate')  AS advdate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lossdesc') AS lossdesc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'pmu_tz_clms'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
