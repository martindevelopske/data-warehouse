-- source: stg_gin_gis_budget_upload_030321  pk: gbu_uwyr
SELECT
  gbu_uwyr,
  gbu_pro_name,
  gbu_pro_code,
  gbu_scl_code,
  gbu_act_code,
  gbu_brn_name,
  gbu_brn_code,
  gbu_jan_amt_renewal,
  gbu_jan_amt_newbiz,
  jan_total,
  gbu_feb_amt_renewal,
  gbu_feb_amt_newbiz,
  feb_total,
  gbu_mar_amt_renewal,
  gbu_mar_amt_newbiz,
  mar_total,
  gbu_apr_amt_renewal,
  gbu_apr_amt_newbiz,
  apr_total,
  gbu_may_amt_renewal,
  gbu_may_amt_newbiz,
  may_total,
  gbu_jun_amt_renewal,
  gbu_jun_amt_newbiz,
  jun_total,
  gbu_jul_amt_renewal,
  gbu_jul_amt_newbiz,
  jul_total,
  gbu_aug_amt_renewal,
  gbu_aug_amt_newbiz,
  aug_total,
  gbu_sep_amt_renewal,
  gbu_sep_amt_newbiz,
  sep_total,
  gbu_oct_amt_renewal,
  gbu_oct_amt_newbiz,
  oct_total,
  gbu_nov_amt_renewal,
  gbu_nov_amt_newbiz,
  nov_total,
  gbu_dec_amt_renewal,
  gbu_dec_amt_newbiz,
  dec_total,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gbu_uwyr ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_gis_budget_upload_030321') }}
ORDER BY gbu_uwyr, valid_from
