-- source: stg_gin_tran_types_budgetbak  pk: gatb_code
SELECT
  gatb_code,
  gatb_gbgt_code,
  gatb_jan_amt,
  gatb_feb_amt,
  gatb_mar_amt,
  gatb_apr_amt,
  gatb_may_amt,
  gatb_jun_amt,
  gatb_jul_amt,
  gatb_aug_amt,
  gatb_sep_amt,
  gatb_oct_amt,
  gatb_nov_amt,
  gatb_dec_amt,
  gatb_tran_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gatb_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_tran_types_budgetbak') }}
ORDER BY gatb_code, valid_from
