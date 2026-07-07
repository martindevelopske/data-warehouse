-- source: GIB.tq_gis.gin_client_discounts  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cdisc_code') AS cdisc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdisc_policy_applicable') AS cdisc_policy_applicable,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdisc_pol_policy_no') AS cdisc_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdisc_wef') AS cdisc_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdisc_wet') AS cdisc_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdisc_disc_type') AS cdisc_disc_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cdisc_disc_rate') AS cdisc_disc_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdisc_remarks') AS cdisc_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdisc_date') AS cdisc_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdisc_prepared_by') AS cdisc_prepared_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cdisc_agn_code') AS cdisc_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdisc_authorised') AS cdisc_authorised,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdisc_auth_by') AS cdisc_auth_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdisc_ref_no') AS cdisc_ref_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdisc_status') AS cdisc_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cdisc_cdisc_code') AS cdisc_cdisc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cdisc_cur_code') AS cdisc_cur_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cdisc_brn_code') AS cdisc_brn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cdisc_act_code') AS cdisc_act_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cdisc_clnt_code') AS cdisc_clnt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_client_discounts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
