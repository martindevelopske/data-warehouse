-- source: stg_gin_home_pack_dp_sch  pk: hpds_code
SELECT
  hpds_code,
  hpds_ipu_code,
  hpds_section,
  hpds_applicable,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY hpds_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_home_pack_dp_sch') }}
ORDER BY hpds_code, valid_from
