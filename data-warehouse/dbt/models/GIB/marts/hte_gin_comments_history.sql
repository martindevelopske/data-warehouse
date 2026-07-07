-- source: stg_hte_gin_comments  pk: rn_
SELECT
  rn_,
  cmnt_agn_code,
  cmnt_code,
  cmnt_date,
  cmnt_organization_code,
  cmnt_pol_batch_no,
  cmnt_prp_code,
  cmnt_user_code,
  cmnt_wef,
  cmnt_wet,
  cmnt_service_provider_code,
  cmnt_version,
  cmnt_alert_type,
  cmnt_assignee_type,
  cmnt_by,
  cmnt_cmb_claim_no,
  cmnt_comment,
  cmnt_comment_type,
  cmnt_pol_policy_no,
  cmnt_reason_edit,
  cmnt_status,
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
FROM {{ ref('stg_hte_gin_comments') }}
ORDER BY rn_, valid_from
