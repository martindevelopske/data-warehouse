-- source: stg_cfc_gis_map_been  pk: beenmap
SELECT
  beenmap,
  cfcno,
  policyno,
  client_code,
  client,
  polno_new,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY beenmap ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_cfc_gis_map_been') }}
ORDER BY beenmap, valid_from
