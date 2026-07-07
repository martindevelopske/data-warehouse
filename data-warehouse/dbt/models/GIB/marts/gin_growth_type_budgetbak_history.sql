-- source: stg_gin_growth_type_budgetbak  pk: grwbgt_code
SELECT
  grwbgt_code,
  grwbgt_gbgt_code,
  grwbgt_growth_type,
  grwbgt_jan_amt,
  grwbgt_feb_amt,
  grwbgt_mar_amt,
  grwbgt_apr_amt,
  grwbgt_may_amt,
  grwbgt_jun_amt,
  grwbgt_jul_amt,
  grwbgt_aug_amt,
  grwbgt_sep_amt,
  grwbgt_oct_amt,
  grwbgt_nov_amt,
  grwbgt_dec_amt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY grwbgt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_growth_type_budgetbak') }}
ORDER BY grwbgt_code, valid_from
