-- source: GIB.tq_gis.gin_pol_stp_data_loaded  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'psd_agnt_policy_id') AS psd_agnt_policy_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_pol_stp_data_loaded'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
