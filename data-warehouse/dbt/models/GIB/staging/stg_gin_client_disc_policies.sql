-- source: GIB.tq_gis.gin_client_disc_policies  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cdscp_code') AS cdscp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cdscp_cdisc_code') AS cdscp_cdisc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdscp_pol_policy_no') AS cdscp_pol_policy_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_client_disc_policies'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
