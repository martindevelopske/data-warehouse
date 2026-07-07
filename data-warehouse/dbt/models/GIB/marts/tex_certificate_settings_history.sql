-- source: stg_tex_certificate_settings  pk: dcs_code
SELECT
  dcs_code,
  dcs_cancellation_url,
  dcs_issuance_url,
  dcs_validation_url,
  dcs_agent_id,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY dcs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tex_certificate_settings') }}
ORDER BY dcs_code, valid_from
