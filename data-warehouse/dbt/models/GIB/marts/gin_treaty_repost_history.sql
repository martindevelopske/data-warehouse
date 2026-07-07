-- source: stg_gin_treaty_repost  pk: gtr_rei_code
SELECT
  gtr_rei_code,
  gtr_pol_batch_no,
  gtr_agn_name,
  gtr_agn_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gtr_rei_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_treaty_repost') }}
ORDER BY gtr_rei_code, valid_from
