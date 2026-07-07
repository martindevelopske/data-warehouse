-- source: stg_gin_clm_settlement  pk: clse_cpmt_code
SELECT
  clse_cpmt_code,
  clse_cmb_claim_no,
  clse_pay_amt,
  clse_pay_remarks,
  clse_reg_clmt_code,
  clse_per_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY clse_cpmt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clm_settlement') }}
ORDER BY clse_cpmt_code, valid_from
