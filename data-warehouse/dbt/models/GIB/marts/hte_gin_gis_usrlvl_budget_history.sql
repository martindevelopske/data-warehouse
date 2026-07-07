-- source: stg_hte_gin_gis_usrlvl_budget  pk: rn_
SELECT
  rn_,
  gusb_apr_amt,
  gusb_aug_amt,
  gusb_brn_code,
  gusb_clnty_code,
  gusb_code,
  gusb_dec_amt,
  gusb_feb_amt,
  gusb_jan_amt,
  gusb_jul_amt,
  gusb_jun_amt,
  gusb_mar_amt,
  gusb_may_amt,
  gusb_nov_amt,
  gusb_oct_amt,
  gusb_organization_code,
  gusb_prgs_code,
  gusb_pro_code,
  gusb_sep_amt,
  gusb_usr_code,
  gusb_uw_yr,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_gin_gis_usrlvl_budget') }}
ORDER BY rn_, valid_from
