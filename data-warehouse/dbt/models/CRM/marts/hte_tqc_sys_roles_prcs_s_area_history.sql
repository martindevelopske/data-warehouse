-- source: stg_hte_tqc_sys_roles_prcs_s_area  pk: rn_
SELECT
  rn_,
  srpsa_credit_limit,
  srpsa_debit_limit,
  srpsa_code,
  srpsa_grant_date,
  srpsa_sprsa_code,
  srpsa_srpra_code,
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
FROM {{ ref('stg_hte_tqc_sys_roles_prcs_s_area') }}
ORDER BY rn_, valid_from
