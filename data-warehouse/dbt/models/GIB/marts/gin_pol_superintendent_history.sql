-- source: stg_gin_pol_superintendent  pk: psurt_code
SELECT
  psurt_code,
  psurt_spr_code,
  psurt_pol_batch_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY psurt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pol_superintendent') }}
ORDER BY psurt_code, valid_from
