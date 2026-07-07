-- source: stg_gin_temp_product_budgt  pk: tpbgt_code
SELECT
  tpbgt_code,
  tpbgt_pro_code,
  tpbgt_scl_code,
  tpbgt_uwyr,
  tpbgt_bt_code,
  tpbgt_brn_code,
  tpbgt_agn_code,
  tpbgt_apprvd,
  tpbgt_apprvd_by,
  tpbgt_jan_amnt,
  tpbgt_feb_amnt,
  tpbgt_mrch_amnt,
  tpbgt_aprl_amnt,
  tpbgt_may_amnt,
  tpbgt_june_amnt,
  tpbgt_july_amnt,
  tpbgt_aug_amnt,
  tpbgt_sept_amnt,
  tpbgt_oct_amnt,
  tpbgt_nov_amnt,
  tpbgt_dec_amnt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tpbgt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_temp_product_budgt') }}
ORDER BY tpbgt_code, valid_from
