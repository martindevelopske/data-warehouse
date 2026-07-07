-- source: stg_hte_gin_business_transactions  pk: rn_
SELECT
  rn_,
  btr_clm_uw,
  btr_credit_code,
  btr_debit_code,
  btr_trans_type,
  btr_credit_code_aliase,
  btr_debit_code_aliase,
  btr_endos_prefix,
  btr_trans_code,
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
FROM {{ ref('stg_hte_gin_business_transactions') }}
ORDER BY rn_, valid_from
