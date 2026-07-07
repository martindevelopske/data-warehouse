-- source: stg_gin_mach_break_props  pk: mabp_mach_foundt
SELECT
  mabp_mach_foundt,
  mabp_special_perils,
  mabp_ipp_code,
  mabp_ipu_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mabp_mach_foundt ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_mach_break_props') }}
ORDER BY mabp_mach_foundt, valid_from
