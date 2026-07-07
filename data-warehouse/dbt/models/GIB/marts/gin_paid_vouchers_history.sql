-- source: stg_gin_paid_vouchers  pk: pv_cpmt_code
SELECT
  pv_cpmt_code,
  pv_cmb_claim_no,
  pv_cpn_no,
  pv_amount,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pv_cpmt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_paid_vouchers') }}
ORDER BY pv_cpmt_code, valid_from
