-- source: stg_gin_quotation_slip_risk_sects  pk: qsrs_code
SELECT
  qsrs_code,
  qsrs_qsr_code,
  qsrs_sect_code,
  qsrs_qsp_code,
  qsrs_quos_code,
  qsrs_limit_amt,
  qsrs_prem_rate,
  qsrs_prem_amt,
  qsrs_sect_sht_desc,
  qsrs_sect_desc,
  qsrs_row_num,
  qsrs_free_limit,
  qsrs_compute,
  qsrs_calc_group,
  qsrs_multiplier_div_factor,
  qsrs_multiplier_rate,
  qsrs_rate_div_factor,
  qsrs_rate_type,
  qsrs_min_premium,
  qsrs_sect_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY qsrs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_quotation_slip_risk_sects') }}
ORDER BY qsrs_code, valid_from
