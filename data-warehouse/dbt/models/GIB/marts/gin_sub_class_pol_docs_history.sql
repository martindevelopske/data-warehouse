-- source: stg_gin_sub_class_pol_docs  pk: scpd_code
SELECT
  scpd_code,
  scpd_name,
  scpd_clp_code,
  scpd_default,
  scpd_wef,
  scpd_wet,
  scpd_schl_precedence,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY scpd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_sub_class_pol_docs') }}
ORDER BY scpd_code, valid_from
