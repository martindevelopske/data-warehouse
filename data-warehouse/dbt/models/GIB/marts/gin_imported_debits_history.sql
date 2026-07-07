-- source: stg_gin_imported_debits  pk: imt_code
SELECT
  imt_code,
  imt_risk_note,
  imt_policy_no,
  imt_insured_name,
  imt_allocation_amount,
  imt_work_fileno,
  imt_exceptions,
  imt_transferred,
  imt_validated,
  imd_mtran_tran_no,
  imt_pol_risk_note,
  imt_agent_code,
  imt_mtran_ref_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY imt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_imported_debits') }}
ORDER BY imt_code, valid_from
