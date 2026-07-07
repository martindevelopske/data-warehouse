-- source: stg_gin_gis_budget  pk: gbgt_code
SELECT
  gbgt_code,
  gbgt_bt_code,
  gbgt_uwyr,
  clp_code,
  gbgt_pro_code,
  gbgt_scl_code,
  gbgt_act_code,
  gbgt_brn_code,
  gbgt_jan_amt,
  gbgt_feb_amt,
  gbgt_mar_amt,
  gbgt_apr_amt,
  gbgt_may_amt,
  gbgt_jun_amt,
  gbgt_jul_amt,
  gbgt_aug_amt,
  gbgt_sep_amt,
  gbgt_oct_amt,
  gbgt_nov_amt,
  gbgt_dec_amt,
  gbgt_agent_type,
  gbgt_cla_code,
  gbgt_prg_code,
  gbgt_gbt_code,
  gbgt_gby_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gbgt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_gis_budget') }}
ORDER BY gbgt_code, valid_from
