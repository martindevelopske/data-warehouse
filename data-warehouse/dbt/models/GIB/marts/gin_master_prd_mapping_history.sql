-- source: stg_gin_master_prd_mapping  pk: mpm_code
SELECT
  mpm_code,
  mpm_pol_batch_no,
  mpm_mtran_no,
  mpm_amount,
  mpm_drcr,
  mpm_posting_date,
  mpm_comm_amt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mpm_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_master_prd_mapping') }}
ORDER BY mpm_code, valid_from
