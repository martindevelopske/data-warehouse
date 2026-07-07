-- source: stg_gin_rev_prod_target_budgets  pk: rptb_code
SELECT
  rptb_code,
  rptb_amount,
  rptb_brn_code,
  rptb_gby_code,
  rptb_rate,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rptb_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_rev_prod_target_budgets') }}
ORDER BY rptb_code, valid_from
