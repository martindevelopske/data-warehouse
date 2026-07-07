-- source: stg_gin_sector_budget  pk: sbgt_code
SELECT
  sbgt_code,
  sbgt_sec_code,
  sbgt_gbgt_code,
  sbgt_jan_amt,
  sbgt_feb_amt,
  sbgt_mar_amt,
  sbgt_apr_amt,
  sbgt_may_amt,
  sbgt_jun_amt,
  sbgt_jul_amt,
  sbgt_aug_amt,
  sbgt_sep_amt,
  sbgt_oct_amt,
  sbgt_nov_amt,
  sbgt_dec_amt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sbgt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_sector_budget') }}
ORDER BY sbgt_code, valid_from
