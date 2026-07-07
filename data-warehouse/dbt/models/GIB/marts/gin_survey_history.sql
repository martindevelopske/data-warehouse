-- source: stg_gin_survey  pk: srv_code
SELECT
  srv_code,
  srv_detail,
  srv_survey_dt,
  srv_property_id,
  srv_alp_proposal_no,
  srv_pol_policy_no,
  srv_pol_ren_endos_no,
  srv_cmb_claim_no,
  srv_ipp_code,
  srv_ipu_code,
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
FROM {{ ref('stg_gin_survey') }}
ORDER BY srv_code, valid_from
