-- source: stg_gin_account_budget  pk: abgt_code
SELECT
  abgt_code,
  abgt_gbgt_code,
  abgt_jan_amt,
  abgt_feb_amt,
  abgt_mar_amt,
  abgt_apr_amt,
  abgt_may_amt,
  abgt_jun_amt,
  abgt_jul_amt,
  abgt_aug_amt,
  abgt_sep_amt,
  abgt_oct_amt,
  abgt_nov_amt,
  abgt_dec_amt,
  abgt_agn_code,
  abgt_gby_code,
  abgt_gbt_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY abgt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_account_budget') }}
ORDER BY abgt_code, valid_from
