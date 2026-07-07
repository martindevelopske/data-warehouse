-- source: stg_hte_gin_causations  pk: rn_
SELECT
  rn_,
  cas_code,
  cas_organization_code,
  cas_version,
  cas_desc,
  cas_sht_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_gin_causations') }}
ORDER BY rn_, valid_from
