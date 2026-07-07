-- source: stg_gin_third_party_losses  pk: tpl_code
SELECT
  tpl_code,
  tpl_tpi_code,
  tpl_desc,
  tpl_amount,
  tpl_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tpl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_third_party_losses') }}
ORDER BY tpl_code, valid_from
