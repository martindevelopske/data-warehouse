-- source: stg_gin_pending_web_payments77  pk: gpw_trans_code
SELECT
  gpw_trans_code,
  gpw_trans_code1,
  gpw_trans_amt,
  gpw_trans_amt3,
  gpw_trans_code5,
  gpw_trans_amt6,
  gpw_trans_amt7,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gpw_trans_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pending_web_payments77') }}
ORDER BY gpw_trans_code, valid_from
