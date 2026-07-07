-- source: stg_gin_travel_policies  pk: gtp_pol_no
SELECT
  gtp_pol_no,
  gtp_quot_code,
  gtp_date_added,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gtp_pol_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_travel_policies') }}
ORDER BY gtp_pol_no, valid_from
