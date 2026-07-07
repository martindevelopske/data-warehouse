-- source: stg_load_account_balances  pk: lab_code
SELECT
  lab_code,
  branch,
  account,
  name,
  amnt_30_days,
  amnt_60_days,
  amnt_90_days,
  over_90_days,
  total,
  agn_code,
  gis_account,
  ready,
  type,
  systm,
  acc_type,
  posted,
  act_code,
  origin,
  address,
  city,
  pin,
  contractperson,
  phone,
  fax,
  email,
  wef,
  current_amt,
  over_120_days,
  unallocated_cash,
  bal_eff_date,
  laccb_loaded,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY lab_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_load_account_balances') }}
ORDER BY lab_code, valid_from
