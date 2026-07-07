-- source: stg_gin_policy_transactions  pk: gtp_code
SELECT
  gtp_code,
  gtp_pol_batch_no,
  gtp_prp_code,
  gtp_request_id,
  gtp_updated_time,
  gtp_posted_time,
  gtp_agn_code,
  gtp_response,
  gtp_retry_counts,
  gtp_posted_status,
  gtp_sticker_no,
  gtp_server_ref_no,
  gtp_server_response,
  gtp_third_party_target_system,
  gtp_target_regulator,
  gtp_manually_posted,
  gtp_module,
  gtp_manually_posting_date,
  gtp_payload,
  gtp_posting_level,
  gtp_post_again,
  gtp_trans_no,
  gtp_ipu_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gtp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_policy_transactions') }}
ORDER BY gtp_code, valid_from
