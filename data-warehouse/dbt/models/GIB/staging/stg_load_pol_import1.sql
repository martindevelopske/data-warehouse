-- source: GIB.tq_gis.load_pol_import1  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pcnt')      AS pcnt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyno') AS policyno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'account')  AS account,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'class')     AS class,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clientno')  AS clientno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inceptdt') AS inceptdt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'uwcalc')    AS uwcalc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brnch')    AS brnch,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agent')    AS agent,
  JSONExtractString(if(op = 'd', before_data, after_data), 'renewal')  AS renewal,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wef')      AS wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wet')      AS wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'type')     AS type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sum')      AS sum,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gross')    AS gross,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_pol_agnt_agent_code') AS a_pol_agnt_agent_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'a_agnt_sht_desc') AS a_agnt_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_pol_brn_code') AS a_pol_brn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'a_pol_brn_sht_desc') AS a_pol_brn_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_pol_pro_code') AS a_pol_pro_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_pol_prp') AS a_pol_prp,
  JSONExtractString(if(op = 'd', before_data, after_data), 'a_pro_sht_desc') AS a_pro_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_scl_code') AS a_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'newclass')  AS newclass,
  JSONExtractString(if(op = 'd', before_data, after_data), 'forload')  AS forload,
  JSONExtractString(if(op = 'd', before_data, after_data), 'a_prp_sht_desc') AS a_prp_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'new_polno') AS new_polno,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'load_pol_import1'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
