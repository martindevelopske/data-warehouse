-- source: stg_gin_busin_policy_excesses_sch  pk: bepx_code
SELECT
  bepx_code,
  bepx_pol_batch_no,
  bepx_item,
  bepx_excess,
  bepx_scl_code,
  bepx_itemno,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bepx_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_busin_policy_excesses_sch') }}
ORDER BY bepx_code, valid_from
