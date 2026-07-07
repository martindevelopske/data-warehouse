-- source: stg_gin_ins_quot_risk_limits  pk: insqrl_code
SELECT
  insqrl_code,
  insqrl_insqr_code,
  insqrl_qrl_code,
  insqrl_quot_code,
  insqrl_sect_code,
  insqrl_sect_sht_desc,
  insqrl_prem_rate,
  insqrl_prem_amt,
  insqrl_min_premium,
  insqrl_rate_type,
  insqrl_rate_desc,
  insqrl_rate_div_factor,
  insqrl_multiplier_rate,
  insqrl_multiplier_div_factor,
  insqrl_free_limit,
  insqrl_remarks,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY insqrl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ins_quot_risk_limits') }}
ORDER BY insqrl_code, valid_from
