-- source: stg_heri_cfc_map  pk: cfc_pol
SELECT
  cfc_pol,
  heri_pol,
  pol_prp_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cfc_pol ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_heri_cfc_map') }}
ORDER BY cfc_pol, valid_from
