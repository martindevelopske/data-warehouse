-- source: stg_tqc_holidays_definitions  pk: thd_desc
SELECT
  thd_desc,
  thd_day,
  thd_mon,
  thd_status,
  thd_cou_code,
  thd_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY thd_desc ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_holidays_definitions') }}
ORDER BY thd_desc, valid_from
