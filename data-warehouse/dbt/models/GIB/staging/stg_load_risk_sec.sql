-- source: GIB.tq_gis.load_risk_sec  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'policy_no_pom') AS policy_no_pom,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rsk')      AS rsk,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rskno')    AS rskno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prl')      AS prl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sect')     AS sect,
  JSONExtractString(if(op = 'd', before_data, after_data), 'si')       AS si,
  JSONExtractString(if(op = 'd', before_data, after_data), 'adj_rate') AS adj_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sec_fap')  AS sec_fap,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ty')       AS ty,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sec_desc') AS sec_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'id')        AS id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sec_batchno') AS sec_batchno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sec_scl')   AS sec_scl,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_code')    AS a_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_ipu_code') AS a_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_sect_code') AS a_sect_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'a_sect_sht_desc') AS a_sect_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_row_num') AS a_row_num,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_calc_group') AS a_calc_group,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_prem_rate') AS a_prem_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'a_rate_type') AS a_rate_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'a_rate_desc') AS a_rate_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'a_sect_type') AS a_sect_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_rate_div_fact') AS a_rate_div_fact,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'load_risk_sec'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
