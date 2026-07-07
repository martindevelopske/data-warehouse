-- source: stg_oauth2_registered_client  pk: id
SELECT
  id,
  client_id,
  client_id_issued_at,
  client_secret,
  client_secret_expires_at,
  client_name,
  client_authentication_methods,
  authorization_grant_types,
  redirect_uris,
  scopes,
  post_logout_redirect_uris,
  client_settings,
  token_settings,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_oauth2_registered_client') }}
ORDER BY id, valid_from
