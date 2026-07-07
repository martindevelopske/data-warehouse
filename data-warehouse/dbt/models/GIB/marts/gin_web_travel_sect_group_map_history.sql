-- source: stg_gin_web_travel_sect_group_map  pk: wtgm_code
SELECT
  wtgm_code,
  wtgm_sect_code,
  wtgm_scl_code,
  wtgm_tsg_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY wtgm_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_travel_sect_group_map') }}
ORDER BY wtgm_code, valid_from
