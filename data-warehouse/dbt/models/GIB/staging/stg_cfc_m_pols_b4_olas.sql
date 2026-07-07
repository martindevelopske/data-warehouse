-- source: GIB.tq_gis.cfc_m_pols_b4_olas  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggtdate')  AS ggtdate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tob')      AS tob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdt')      AS pdt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'freq')     AS freq,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyno') AS policyno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cfcno')    AS cfcno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cfcagtno') AS cfcagtno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pyty')     AS pyty,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cltcode')  AS cltcode,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dueinst')   AS dueinst,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdinst')    AS pdinst,
  JSONExtractString(if(op = 'd', before_data, after_data), 'nextdue')  AS nextdue,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'anv')       AS anv,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'uwyr')      AS uwyr,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'cfc_m_pols_b4_olas'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
