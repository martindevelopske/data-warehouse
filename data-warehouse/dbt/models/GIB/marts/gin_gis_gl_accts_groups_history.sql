-- source: stg_gin_gis_gl_accts_groups  pk: gggap_code
SELECT
  gggap_code,
  ggap_sht_desc,
  gggap_desc,
  gggap_authorised,
  gggap_authorised_by,
  gggap_authorised_date,
  gggap_sht_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gggap_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_gis_gl_accts_groups') }}
ORDER BY gggap_code, valid_from
