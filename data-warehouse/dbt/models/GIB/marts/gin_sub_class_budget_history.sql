-- source: stg_gin_sub_class_budget  pk: sbgt_code
SELECT
  sbgt_code,
  sbgt_uwyr,
  sbgt_scl_code,
  sbgt_brn_code,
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
  sbgt_jan_comm,
  sbgt_feb_comm,
  sbgt_mar_comm,
  sbgt_apr_comm,
  sbgt_may_comm,
  sbgt_jun_comm,
  sbgt_jul_comm,
  sbgt_aug_comm,
  sbgt_sep_comm,
  sbgt_oct_comm,
  sbgt_nov_comm,
  sbgt_dec_comm,
  sbgt_jan_incur_claim,
  sbgt_feb_incur_claim,
  sbgt_mar_incur_claim,
  sbgt_apr_incur_claim,
  sbgt_may_incur_claim,
  sbgt_jun_incur_claim,
  sbgt_jul_incur_claim,
  sbgt_aug_incur_claim,
  sbgt_sep_incur_claim,
  sbgt_oct_incur_claim,
  sbgt_nov_incur_claim,
  sbgt_dec_incur_claim,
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
FROM {{ ref('stg_gin_sub_class_budget') }}
ORDER BY sbgt_code, valid_from
