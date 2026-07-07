-- source: stg_gin_subclass_budgetbak  pk: sclbgt_code
SELECT
  sclbgt_code,
  sclbgt_gbgt_code,
  sclbgt_scl_code,
  sclbgt_jan_amt,
  sclbgt_feb_amt,
  sclbgt_mar_amt,
  sclbgt_apr_amt,
  sclbgt_may_amt,
  sclbgt_jun_amt,
  sclbgt_jul_amt,
  sclbgt_aug_amt,
  sclbgt_sep_amt,
  sclbgt_oct_amt,
  sclbgt_nov_amt,
  sclbgt_dec_amt,
  sclbgt_brn_code,
  sclbgt_uwyr,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sclbgt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_subclass_budgetbak') }}
ORDER BY sclbgt_code, valid_from
