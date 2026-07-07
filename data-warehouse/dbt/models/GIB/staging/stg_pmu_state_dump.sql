-- source: GIB.tq_gis.pmu_state_dump  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'country')  AS country,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ty')       AS ty,
  JSONExtractString(if(op = 'd', before_data, after_data), 'account')  AS account,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trndate')  AS trndate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tob')      AS tob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trnno')    AS trnno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policy_claim') AS policy_claim,
  JSONExtractString(if(op = 'd', before_data, after_data), 'client')   AS client,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grsamt')    AS grsamt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sd')        AS sd,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tl')        AS tl,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'extras')    AS extras,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bcom')      AS bcom,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wht')       AS wht,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'settled')   AS settled,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'netdue')    AS netdue,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'pmu_state_dump'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
