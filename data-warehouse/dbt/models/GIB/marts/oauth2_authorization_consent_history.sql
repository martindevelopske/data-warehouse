-- source: stg_oauth2_authorization_consent  pk: registered_client_id
SELECT
  registered_client_id,
  principal_name,
  authorities,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY registered_client_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_oauth2_authorization_consent') }}
ORDER BY registered_client_id, valid_from
