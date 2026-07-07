-- source: stg_tqc_agencies_ira_nos  pk: ain_brn_name
SELECT
  ain_brn_name,
  ain_sht_desc,
  ain_name,
  ain_current_reg_code,
  ain_account_mngr,
  ain_new_reg_code,
  ain_acc_mngr_agn_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ain_brn_name ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_agencies_ira_nos') }}
ORDER BY ain_brn_name, valid_from
