-- source: stg_gin_ren_policy_excess  pk: polex_code
SELECT
  polex_code,
  polex_amount,
  polex_rate_type,
  polex_comments,
  polex_ipu_code,
  polex_ipp_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY polex_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ren_policy_excess') }}
ORDER BY polex_code, valid_from
