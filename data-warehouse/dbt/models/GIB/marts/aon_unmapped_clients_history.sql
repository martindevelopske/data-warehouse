-- source: stg_aon_unmapped_clients  pk: prpcode
SELECT
  prpcode,
  rskid,
  maxwef,
  riskcnt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY prpcode ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_aon_unmapped_clients') }}
ORDER BY prpcode, valid_from
