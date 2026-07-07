-- source: stg_gin_comments  pk: cmnt_code
SELECT
  cmnt_code,
  cmnt_prp_code,
  cmnt_agn_code,
  cmnt_pol_policy_no,
  cmnt_cmb_claim_no,
  cmnt_comment,
  cmnt_status,
  cmnt_by,
  cmnt_date,
  cmnt_wef,
  cmnt_wet,
  cmnt_comment_type,
  cmnt_alert_type,
  cmnt_assignee_type,
  cmnt_pol_batch_no,
  cmnt_user_code,
  cmnt_service_provider_code,
  cmnt_reason_edit,
  cmnt_organization_code,
  cmnt_version,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cmnt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_comments') }}
ORDER BY cmnt_code, valid_from
