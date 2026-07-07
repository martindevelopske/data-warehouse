-- source: GIB.tq_gis.gin_channel_mix_budgets  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmb_code')  AS cmb_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmb_proposed_percentage') AS cmb_proposed_percentage,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmb_actual_percentage') AS cmb_actual_percentage,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmb_act_code') AS cmb_act_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmb_gby_code') AS cmb_gby_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_channel_mix_budgets'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
