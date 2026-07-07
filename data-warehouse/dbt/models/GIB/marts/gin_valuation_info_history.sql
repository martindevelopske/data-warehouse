-- source: stg_gin_valuation_info  pk: vlt_code
SELECT
  vlt_code,
  vlt_request_date,
  vlt_valuers_code,
  vlt_rpt,
  vlt_prp_code,
  vlt_property,
  vlt_pol_batch_no,
  vlt_pol_policy_no,
  vlt_survey_value,
  vlt_entry_date,
  vlt_approved,
  vlt_approved_dt,
  vlt_approved_by,
  vlt_prepared_by,
  vlt_letter_memo,
  vlt_quot_code,
  vlt_quot_no,
  vlt_module_lvl,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY vlt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_valuation_info') }}
ORDER BY vlt_code, valid_from
