-- source: stg_tqc_authorization_levels  pk: tqal_code
SELECT
  tqal_code,
  tqal_sprsa_code,
  tqal_level_id,
  tqal_srls_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tqal_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_authorization_levels') }}
ORDER BY tqal_code, valid_from
