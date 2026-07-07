-- source: stg_gin_prod_pol_docs  pk: ppd_name
SELECT
  ppd_name,
  ppd_pro_code,
  ppd_default,
  ppd_wef,
  ppd_wet,
  ppd_scls_precedence,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ppd_name ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_prod_pol_docs') }}
ORDER BY ppd_name, valid_from
