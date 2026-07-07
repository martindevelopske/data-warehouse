-- source: GIB.tq_gis.gin_budget_typesbak  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'bt_code')  AS bt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bt_name')  AS bt_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bt_desc')  AS bt_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bt_default') AS bt_default,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bt_pro_lvl') AS bt_pro_lvl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bt_act_lvl') AS bt_act_lvl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bt_brn_lvl') AS bt_brn_lvl,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_budget_typesbak'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
