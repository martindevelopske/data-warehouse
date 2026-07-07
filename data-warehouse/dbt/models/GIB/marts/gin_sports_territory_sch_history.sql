-- source: stg_gin_sports_territory_sch  pk: spt_code
SELECT
  spt_code,
  spt_ipu_pol_batch_no,
  spt_territorial_limit,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY spt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_sports_territory_sch') }}
ORDER BY spt_code, valid_from
