-- source: stg_tqc_user_divisions  pk: usd_code
SELECT
  usd_code,
  usd_usr_code,
  usd_div_code,
  usd_default,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY usd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_user_divisions') }}
ORDER BY usd_code, valid_from
