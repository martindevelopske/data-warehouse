-- source: stg_gin_policy_allocations  pk: pal_code
SELECT
  pal_code,
  pal_pol_batch_no,
  pal_mtran_no,
  pal_ref_no,
  pal_amount,
  pal_comm_inclusive,
  pal_narration,
  pal_mtran_ref_no,
  pal_vat_inclusive,
  pal_mtran_bal,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pal_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_policy_allocations') }}
ORDER BY pal_code, valid_from
