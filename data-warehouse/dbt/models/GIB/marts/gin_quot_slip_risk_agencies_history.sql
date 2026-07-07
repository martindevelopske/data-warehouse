-- source: stg_gin_quot_slip_risk_agencies  pk: qsra_code
SELECT
  qsra_code,
  qsra_qsr_code,
  qsra_qspa_code,
  qsra_excess,
  qsra_limit_amt,
  qsra_prem_rate,
  qsra_prem_amt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY qsra_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_quot_slip_risk_agencies') }}
ORDER BY qsra_code, valid_from
