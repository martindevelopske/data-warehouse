-- source: stg_gin_xol_cleaned  pk: transtype
SELECT
  transtype,
  cmb_claim_no,
  transno,
  netpd,
  netrec,
  amount,
  date_authorised,
  deductible,
  accrued_amt,
  xol_exptd_amt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY transtype ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_xol_cleaned') }}
ORDER BY transtype, valid_from
