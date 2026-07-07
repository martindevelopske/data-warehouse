-- source: GIB.tq_gis.gin_deleted_endorsements  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'de_code')   AS de_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'de_pol_batch_no') AS de_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'de_pol_ren_endos_no') AS de_pol_ren_endos_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'del_pol_policy_no') AS del_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'del_pol_del_user') AS del_pol_del_user,
  JSONExtractString(if(op = 'd', before_data, after_data), 'del_pol_del_date') AS del_pol_del_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_deleted_endorsements'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
