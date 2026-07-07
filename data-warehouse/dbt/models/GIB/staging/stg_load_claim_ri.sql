-- source: GIB.tq_gis.load_claim_ri  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'claim_no') AS claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'initial_re_ri') AS initial_re_ri,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'paid_to_dt_ri') AS paid_to_dt_ri,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'curr_reser_ri') AS curr_reser_ri,
  JSONExtractString(if(op = 'd', before_data, after_data), 'typ')      AS typ,
  JSONExtractString(if(op = 'd', before_data, after_data), 'reins_ac') AS reins_ac,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pcent')     AS pcent,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_rei_code') AS a_rei_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_trs_code') AS a_trs_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'a_trs_sht_desc') AS a_trs_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_yr')      AS a_yr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_pol_batch_no') AS a_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_scl_code') AS a_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'a_trs_id') AS a_trs_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'a_ta_code') AS a_ta_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'load_claim_ri'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
