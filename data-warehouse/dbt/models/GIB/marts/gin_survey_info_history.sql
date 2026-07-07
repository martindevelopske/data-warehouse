-- source: stg_gin_survey_info  pk: srv_code
SELECT
  srv_code,
  srv_date,
  srv_entry_date,
  srv_surveyor_code,
  srv_rpt,
  srv_prp_code,
  srv_property,
  srv_pol_batch_no,
  srv_pol_policy_no,
  srv_survey_value,
  srv_fee_pct,
  srv_prepared_by,
  srv_approved_by,
  srv_letter_memo,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY srv_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_survey_info') }}
ORDER BY srv_code, valid_from
