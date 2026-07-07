-- source: stg_load_risk_note  pk: reg_no
SELECT
  reg_no,
  vehicle_make,
  model,
  yr_man,
  policy,
  value,
  cover_type,
  account,
  insured,
  premium,
  a_batch_no,
  a_endorse_no,
  a_wef,
  a_wet,
  a_covt_code,
  a_covt_sht_desc,
  a_ipu_polin_code,
  a_ipu_prp_code,
  a_uw_yr,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY reg_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_load_risk_note') }}
ORDER BY reg_no, valid_from
