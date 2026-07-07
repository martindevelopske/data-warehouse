-- source: GIB.tq_gis.upr_cleaning_data  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'ty')       AS ty,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pr_pol_batch_no') AS pr_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rskrg_ipu_code') AS rskrg_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pr_pol_policy_no') AS pr_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pr_pol_ren_endos_no') AS pr_pol_ren_endos_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pr_wef_dt') AS pr_wef_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pr_wet_dt') AS pr_wet_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pr_transaction_date') AS pr_transaction_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pr_policy_cover_from') AS pr_policy_cover_from,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pr_policy_cover_to') AS pr_policy_cover_to,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rskrg_risk_cover_from') AS rskrg_risk_cover_from,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rskrg_risk_cover_to') AS rskrg_risk_cover_to,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'difmonth')  AS difmonth,
  JSONExtractString(if(op = 'd', before_data, after_data), 'newcoverfrom') AS newcoverfrom,
  JSONExtractString(if(op = 'd', before_data, after_data), 'newcoverto') AS newcoverto,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ipu_wef')  AS ipu_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ipu_wet')  AS ipu_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ipu_eff_wef') AS ipu_eff_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ipu_eff_wet') AS ipu_eff_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cleaned')  AS cleaned,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'no')        AS no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'toclean')  AS toclean,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdt')      AS pdt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'upr_cleaning_data'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
