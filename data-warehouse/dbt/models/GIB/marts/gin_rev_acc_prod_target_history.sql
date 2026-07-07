-- source: stg_gin_rev_acc_prod_target  pk: rapt_code
SELECT
  rapt_code,
  rapt_amount,
  rapt_agn_code,
  rapt_rptb_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rapt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_rev_acc_prod_target') }}
ORDER BY rapt_code, valid_from
