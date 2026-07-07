-- source: stg_hte_tqc_sso_tokens  pk: rn_
SELECT
  rn_,
  code,
  access_token,
  client_id,
  expires_in,
  not_before_policy,
  refresh_token,
  refresh_token_expires_in,
  scope,
  session_state,
  token_type,
  username,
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
FROM {{ ref('stg_hte_tqc_sso_tokens') }}
ORDER BY rn_, valid_from
