-- source: stg_tqc_web_product_categories  pk: twpc_code
SELECT
  twpc_code,
  twpc_sys_code,
  twpc_name,
  twpc_description,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY twpc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_web_product_categories') }}
ORDER BY twpc_code, valid_from
