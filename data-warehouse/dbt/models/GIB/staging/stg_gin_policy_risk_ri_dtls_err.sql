-- source: GIB.tq_gis.gin_policy_risk_ri_dtls_err  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prrd_code') AS prrd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prrd_ipu_code') AS prrd_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prrd_idx')  AS prrd_idx,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prrd_tran_no') AS prrd_tran_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prrd_wef') AS prrd_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prrd_wet') AS prrd_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prrd_current') AS prrd_current,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prrd_comp_retention') AS prrd_comp_retention,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prrd_avail_fulc_bal') AS prrd_avail_fulc_bal,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prrd_gross_comp_retention') AS prrd_gross_comp_retention,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prrd_facre_amount') AS prrd_facre_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prrd_com_retention_rate') AS prrd_com_retention_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prrd_grp_si_risk_pct') AS prrd_grp_si_risk_pct,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prrd_grp_top_loc') AS prrd_grp_top_loc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prrd_grp_comp_gross_ret') AS prrd_grp_comp_gross_ret,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prrd_grp_comp_net_ret') AS prrd_grp_comp_net_ret,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prrd_ri_prem') AS prrd_ri_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prrd_excess_pct') AS prrd_excess_pct,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prrd_comp_net_rate') AS prrd_comp_net_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prrd_prorata_days') AS prrd_prorata_days,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prrd_prev_facre_rate') AS prrd_prev_facre_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prrd_refund_prem') AS prrd_refund_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prrd_prev_ret_rate') AS prrd_prev_ret_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prrd_prev_net_rate') AS prrd_prev_net_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prrd_auth_dt') AS prrd_auth_dt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prrd_facre_rate') AS prrd_facre_rate,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_policy_risk_ri_dtls_err'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
