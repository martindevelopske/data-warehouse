-- source: GIB.tq_gis.gin_accts_grps_auth_hist  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gggaph_code') AS gggaph_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gggaph_gggap_code') AS gggaph_gggap_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggaph_sht_desc') AS ggaph_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gggaph_usr_username') AS gggaph_usr_username,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gggaph_auth_change_date') AS gggaph_auth_change_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_accts_grps_auth_hist'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
