-- source: stg_geminiaintermidiaries  pk: accountcode
SELECT
  accountcode,
  accounttype,
  agencybroker,
  address1,
  address2,
  citytown,
  idnumber,
  joiningdate,
  loaded,
  tranno,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY accountcode ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_geminiaintermidiaries') }}
ORDER BY accountcode, valid_from
