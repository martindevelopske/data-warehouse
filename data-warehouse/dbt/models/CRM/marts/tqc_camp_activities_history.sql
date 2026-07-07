-- source: stg_tqc_camp_activities  pk: cma_code
SELECT
  cma_code,
  cma_cmp_code,
  cma_act_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cma_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_camp_activities') }}
ORDER BY cma_code, valid_from
