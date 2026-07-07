-- source: stg_gin_buildings_dp_sch_xtra  pk: bdsx_code
SELECT
  bdsx_code,
  bdsx_bds_code,
  bdsx_ipu_code,
  bdsx_tot_si,
  bdsx_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bdsx_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_buildings_dp_sch_xtra') }}
ORDER BY bdsx_code, valid_from
