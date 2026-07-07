-- source: GIB.tq_gis.load_risks  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cnt')       AS cnt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'riskid')   AS riskid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'descn')    AS descn,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clientno')  AS clientno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wef')      AS wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wet')      AS wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyno') AS policyno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cove')     AS cove,
  JSONExtractString(if(op = 'd', before_data, after_data), 'si')       AS si,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gp')       AS gp,
  JSONExtractString(if(op = 'd', before_data, after_data), 'renewal')  AS renewal,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_prp_code') AS a_prp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_polin_code') AS a_polin_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_batch_no') AS a_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_scl_code') AS a_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_covt_code') AS a_covt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'a_covt_sht_desc') AS a_covt_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'load_risks'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
