-- source: stg_gin_trend_terr_limit_sch  pk: trndte_code
SELECT
  trndte_code,
  trndte_ipu_code,
  trndte_territ_limits,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY trndte_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_trend_terr_limit_sch') }}
ORDER BY trndte_code, valid_from
