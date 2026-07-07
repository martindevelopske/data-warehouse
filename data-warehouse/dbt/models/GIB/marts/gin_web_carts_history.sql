-- source: stg_gin_web_carts  pk: wct_code
SELECT
  wct_code,
  wct_clnt_code,
  wct_status,
  wct_amt,
  wct_curr,
  wct_date,
  wct_type,
  wct_email,
  wct_name,
  wct_agnt_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY wct_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_carts') }}
ORDER BY wct_code, valid_from
