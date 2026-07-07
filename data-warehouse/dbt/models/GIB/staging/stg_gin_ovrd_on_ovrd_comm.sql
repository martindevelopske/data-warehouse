-- source: GIB.tq_gis.gin_ovrd_on_ovrd_comm  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ooc_code')  AS ooc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ooc_act_code') AS ooc_act_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ooc_applyon_act_code') AS ooc_applyon_act_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ooc_ov_rate') AS ooc_ov_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ooc_ov_comm') AS ooc_ov_comm,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ooc_ov_wthtx_rate') AS ooc_ov_wthtx_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ooc_ov_wthtx_amt') AS ooc_ov_wthtx_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ooc_agn_code') AS ooc_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ooc_drcr') AS ooc_drcr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ooc_trans_no') AS ooc_trans_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ovrd_on_ovrd_comm'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
