-- source: stg_gin_web_third_party_tokens  pk: gwd_code
SELECT
  gwd_code,
  gwtpt_provider,
  gwtpt_expires_in,
  gwtpt_token_value,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gwd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_third_party_tokens') }}
ORDER BY gwd_code, valid_from
