-- source: stg_gin_quot_slip_agn_risk_sects  pk: qsars_code
SELECT
  qsars_code,
  qsars_qsra_code,
  qsars_qsrs_code,
  qsars_qsr_code,
  qsars_sect_code,
  qsars_qsp_code,
  qsars_quos_code,
  qsars_limit_amt,
  qsars_prem_rate,
  qsars_prem_amt,
  qsars_sect_desc,
  qsars_sect_sht_desc,
  qsars_row_num,
  qsars_free_limit,
  qsars_min_premium,
  qsars_compute,
  qsars_calc_group,
  qsars_multiplier_div_factor,
  qsars_multiplier_rate,
  qsars_rate_div_factor,
  qsars_rate_type,
  qsars_sect_type,
  qsars_si_limit_type,
  qsars_si_rate,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY qsars_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_quot_slip_agn_risk_sects') }}
ORDER BY qsars_code, valid_from
