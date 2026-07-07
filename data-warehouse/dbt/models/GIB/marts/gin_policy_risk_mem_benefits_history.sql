-- source: stg_gin_policy_risk_mem_benefits  pk: prmb_code
SELECT
  prmb_code,
  prmb_med_code,
  prmb_ipu_code,
  prmb_pol_batch_no,
  prmb_unit_prem,
  prmb_loading,
  prmb_prem,
  prmb_entry,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY prmb_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_policy_risk_mem_benefits') }}
ORDER BY prmb_code, valid_from
