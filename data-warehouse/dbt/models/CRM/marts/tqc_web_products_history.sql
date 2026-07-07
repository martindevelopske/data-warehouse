-- source: stg_tqc_web_products  pk: twp_code
SELECT
  twp_code,
  twp_twpc_code,
  twp_prod_code,
  twp_prod_desc,
  twp_bind_code,
  twp_binder,
  twp_agn_code,
  twp_aga_code,
  twp_application_form,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY twp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_web_products') }}
ORDER BY twp_code, valid_from
