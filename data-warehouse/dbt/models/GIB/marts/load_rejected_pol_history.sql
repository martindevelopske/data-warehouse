-- source: stg_load_rejected_pol  pk: polcnt
SELECT
  polcnt,
  policyno,
  pcnt,
  errors,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY polcnt ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_load_rejected_pol') }}
ORDER BY polcnt, valid_from
