-- source: stg_gin_home_pack_sch  pk: hpsc_code
SELECT
  hpsc_code,
  hpsc_benefit,
  hpsc_constructed_of,
  hpsc_limit,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY hpsc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_home_pack_sch') }}
ORDER BY hpsc_code, valid_from
