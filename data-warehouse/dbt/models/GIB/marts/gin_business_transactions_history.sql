-- source: stg_gin_business_transactions  pk: btr_trans_code
SELECT
  btr_trans_code,
  btr_trans_type,
  btr_debit_code,
  btr_credit_code,
  btr_clm_uw,
  btr_endos_prefix,
  btr_credit_code_aliase,
  btr_debit_code_aliase,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY btr_trans_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_business_transactions') }}
ORDER BY btr_trans_code, valid_from
