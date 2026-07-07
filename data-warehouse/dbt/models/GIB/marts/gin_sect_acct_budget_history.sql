-- source: stg_gin_sect_acct_budget  pk: sagt_code
SELECT
  sagt_code,
  sagt_sbgt_code,
  sagt_abgt_code,
  sagt_jan_amt,
  sagt_feb_amt,
  sagt_mar_amt,
  sagt_apr_amt,
  sagt_may_amt,
  sagt_jun_amt,
  sagt_jul_amt,
  sagt_aug_amt,
  sagt_sep_amt,
  sagt_oct_amt,
  sagt_nov_amt,
  sagt_dec_amt,
  sagt_gbtt_tran_type,
  sagt_gby_code,
  sagt_gbt_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sagt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_sect_acct_budget') }}
ORDER BY sagt_code, valid_from
