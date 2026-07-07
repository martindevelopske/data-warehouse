-- source: stg_gin_temp_claim_data  pk: branch
SELECT
  branch,
  cmb_loss_date_time,
  cmb_time,
  class_group,
  sub_class,
  policy_number,
  endorsement_number,
  claim_no,
  risk_id,
  cert,
  cert_issue_date,
  cert_wef,
  cert_wet,
  cert_issued_by,
  client_name,
  agent,
  incurred,
  cmb_loss_desc,
  cmb_ipu_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY branch ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_temp_claim_data') }}
ORDER BY branch, valid_from
