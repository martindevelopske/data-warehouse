-- source: stg_tqc_sys_roles_prcs_s_area  pk: srpsa_code
SELECT
  srpsa_code,
  srpsa_srpra_code,
  srpsa_sprsa_code,
  srpsa_debit_limit,
  srpsa_credit_limit,
  srpsa_grant_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY srpsa_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_sys_roles_prcs_s_area') }}
ORDER BY srpsa_code, valid_from
