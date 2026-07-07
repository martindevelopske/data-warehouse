-- source: stg_oauth_client_token  pk: authentication_id
SELECT
  authentication_id,
  token_id,
  token,
  user_name,
  client_id,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY authentication_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_oauth_client_token') }}
ORDER BY authentication_id, valid_from
