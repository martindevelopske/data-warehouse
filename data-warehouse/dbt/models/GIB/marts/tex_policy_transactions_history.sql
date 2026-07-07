-- source: stg_tex_policy_transactions  pk: tpt_id
SELECT
  tpt_id,
  gtp_posted_status,
  gtp_posted_time,
  gtp_request_id,
  gtp_response,
  gtp_retry_counts,
  gtp_server_ref_no,
  gtp_server_response,
  gtp_sticker_no,
  gtp_updated_time,
  gtp_prp_code,
  gtp_agn_code,
  tpt_pol_id,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tpt_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tex_policy_transactions') }}
ORDER BY tpt_id, valid_from
