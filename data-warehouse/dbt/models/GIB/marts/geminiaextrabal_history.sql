-- source: stg_geminiaextrabal  pk: accyear
SELECT
  accyear,
  accmonth,
  acccode,
  acctype,
  accountname,
  bal,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY accyear ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_geminiaextrabal') }}
ORDER BY accyear, valid_from
