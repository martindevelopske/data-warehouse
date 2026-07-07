-- source: stg_gin_ovrd_on_ovrd_comm  pk: ooc_code
SELECT
  ooc_code,
  ooc_act_code,
  ooc_applyon_act_code,
  ooc_ov_rate,
  ooc_ov_comm,
  ooc_ov_wthtx_rate,
  ooc_ov_wthtx_amt,
  ooc_agn_code,
  ooc_drcr,
  ooc_trans_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ooc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ovrd_on_ovrd_comm') }}
ORDER BY ooc_code, valid_from
