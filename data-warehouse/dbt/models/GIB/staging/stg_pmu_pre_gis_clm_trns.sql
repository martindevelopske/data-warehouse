-- source: GIB.tq_gis.pmu_pre_gis_clm_trns  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'country')  AS country,
  JSONExtractString(if(op = 'd', before_data, after_data), 'year')     AS year,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pd')       AS pd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdt')      AS pdt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tob')      AS tob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trndate')  AS trndate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trnno')    AS trnno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policy')   AS policy,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clientac') AS clientac,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agency')   AS agency,
  JSONExtractString(if(op = 'd', before_data, after_data), 'claimnumber') AS claimnumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clmnostd') AS clmnostd,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grsamt')    AS grsamt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'man')       AS man,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qst')       AS qst,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fsplus')    AS fsplus,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'snsplus')   AS snsplus,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'thdsplus')  AS thdsplus,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'facri')     AS facri,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'own')       AS own,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gisclmno') AS gisclmno,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'pmu_pre_gis_clm_trns'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
