-- source: stg_gin_company_memo_reminders  pk: remndr_code
SELECT
  remndr_code,
  remndr_date,
  remndr_comem_code,
  remndr_user,
  remndr_num,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY remndr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_company_memo_reminders') }}
ORDER BY remndr_code, valid_from
