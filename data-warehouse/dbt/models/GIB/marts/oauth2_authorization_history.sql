-- source: stg_oauth2_authorization  pk: id
SELECT
  id,
  registered_client_id,
  principal_name,
  authorization_grant_type,
  authorized_scopes,
  attributes,
  state,
  user_code_value,
  authorization_code_value,
  authorization_code_issued_at,
  device_code_expires_at,
  device_code_issued_at,
  user_code_expires_at,
  user_code_issued_at,
  authorization_code_expires_at,
  authorization_code_metadata,
  access_token_value,
  access_token_issued_at,
  access_token_expires_at,
  access_token_metadata,
  access_token_type,
  device_code_value,
  access_token_scopes,
  oidc_id_token_value,
  oidc_id_token_issued_at,
  oidc_id_token_expires_at,
  oidc_id_token_metadata,
  refresh_token_value,
  device_code_metadata,
  user_code_metadata,
  refresh_token_issued_at,
  refresh_token_expires_at,
  refresh_token_metadata,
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
FROM {{ ref('stg_oauth2_authorization') }}
ORDER BY id, valid_from
