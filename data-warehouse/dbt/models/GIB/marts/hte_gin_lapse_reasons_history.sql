-- source: stg_hte_gin_lapse_reasons  pk: rn_
SELECT
  rn_,
  lap_code,
  lap_organization_code,
  lap_version,
  lap_reason,
  lap_sht_desc,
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
FROM {{ ref('stg_hte_gin_lapse_reasons') }}
ORDER BY rn_, valid_from
