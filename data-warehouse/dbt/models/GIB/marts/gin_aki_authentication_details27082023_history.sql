-- source: stg_gin_aki_authentication_details27082023  pk: aad_code
SELECT
  aad_code,
  aad_authorization,
  aad_sub_key,
  aad_user_id,
  issued_at,
  expires_at,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY aad_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_aki_authentication_details27082023') }}
ORDER BY aad_code, valid_from
