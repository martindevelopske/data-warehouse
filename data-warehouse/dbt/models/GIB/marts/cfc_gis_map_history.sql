-- source: stg_cfc_gis_map  pk: cfcno
SELECT
  cfcno,
  policyno,
  client_code,
  client_name,
  load_ready,
  load_success,
  polno_new,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cfcno ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_cfc_gis_map') }}
ORDER BY cfcno, valid_from
