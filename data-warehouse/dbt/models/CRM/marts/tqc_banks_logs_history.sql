-- source: stg_tqc_banks_logs  pk: bnkl_code
SELECT
  bnkl_code,
  bnkl_bank_old,
  bnkl_bank_curr,
  bnkl_bank_new,
  bnkl_user,
  bnkl_action,
  bnkl_date,
  bnkl_bnk_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bnkl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_banks_logs') }}
ORDER BY bnkl_code, valid_from
