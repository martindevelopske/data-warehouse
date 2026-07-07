-- source: stg_gin_xol_premium_payments  pk: xpp_code
SELECT
  xpp_code,
  xpp_xp_code,
  xpp_payable_amt,
  xpp_date,
  xpp_prepared_by,
  xpp_prepared_date,
  xpp_authorized_by,
  xpp_authorized_date,
  xpp_authorized,
  xpp_drcr_no,
  xpp_due_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY xpp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_xol_premium_payments') }}
ORDER BY xpp_code, valid_from
