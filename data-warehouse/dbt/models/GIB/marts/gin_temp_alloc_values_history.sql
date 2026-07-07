-- source: stg_gin_temp_alloc_values  pk: tem_code
SELECT
  tem_code,
  tem_alloc_value,
  tem_selected,
  tem_transno,
  tem_user,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tem_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_temp_alloc_values') }}
ORDER BY tem_code, valid_from
