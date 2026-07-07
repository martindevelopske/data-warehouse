-- source: stg_gin_fixed_transactions  pk: ft_trnt_code
SELECT
  ft_trnt_code,
  ft_scl_code,
  ft_order,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ft_trnt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_fixed_transactions') }}
ORDER BY ft_trnt_code, valid_from
