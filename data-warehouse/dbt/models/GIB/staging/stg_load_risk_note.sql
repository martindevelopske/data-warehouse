-- source: GIB.tq_gis.load_risk_note  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'reg_no')   AS reg_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vehicle_make') AS vehicle_make,
  JSONExtractString(if(op = 'd', before_data, after_data), 'model')    AS model,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'yr_man')    AS yr_man,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policy')   AS policy,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'value')     AS value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cover_type') AS cover_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'account')  AS account,
  JSONExtractString(if(op = 'd', before_data, after_data), 'insured')  AS insured,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'premium')   AS premium,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_batch_no') AS a_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'a_endorse_no') AS a_endorse_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'a_wef')    AS a_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'a_wet')    AS a_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_covt_code') AS a_covt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'a_covt_sht_desc') AS a_covt_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_ipu_polin_code') AS a_ipu_polin_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_ipu_prp_code') AS a_ipu_prp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_uw_yr')   AS a_uw_yr,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'load_risk_note'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
