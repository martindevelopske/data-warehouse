-- source: stg_gin_currency_dtls  pk: curd_code
SELECT
  curd_code,
  curd_cur_code,
  curd_round_off,
  curd_tolerance_amt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY curd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_currency_dtls') }}
ORDER BY curd_code, valid_from
