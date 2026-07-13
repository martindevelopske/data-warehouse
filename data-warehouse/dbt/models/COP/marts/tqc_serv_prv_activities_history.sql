-- source: stg_tqc_serv_prv_activities  pk: spa_code
SELECT
  spa_code,
  spa_spt_code,
  spa_spt_sht_desc,
  spa_spr_code,
  spa_spr_sht_desc,
  spt_main_act,
  spa_desc,
  spa_spta_code,
  spa_restrict_on_debit_balance,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY spa_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_serv_prv_activities') }}
ORDER BY spa_code, valid_from
