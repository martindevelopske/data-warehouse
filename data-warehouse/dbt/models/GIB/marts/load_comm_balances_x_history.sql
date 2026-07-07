-- source: stg_load_comm_balances_x  pk: branch
SELECT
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
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY branch ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_load_comm_balances_x') }}
ORDER BY branch, valid_from
