-- source: stg_gin_user_security_questions  pk: useq_code
SELECT
  useq_code,
  useq_useq_code,
  useq_answer,
  useq_date_updated,
  useq_clnt_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY useq_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_user_security_questions') }}
ORDER BY useq_code, valid_from
