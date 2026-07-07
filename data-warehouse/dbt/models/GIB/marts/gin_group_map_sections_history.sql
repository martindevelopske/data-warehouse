-- source: stg_gin_group_map_sections  pk: gms_gs_code
SELECT
  gms_gs_code,
  gms_sect_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gms_gs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_group_map_sections') }}
ORDER BY gms_gs_code, valid_from
