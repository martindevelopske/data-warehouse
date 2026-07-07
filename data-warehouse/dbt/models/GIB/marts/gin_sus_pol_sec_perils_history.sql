-- source: stg_gin_sus_pol_sec_perils  pk: gpsp_per_code
SELECT
  gpsp_per_code,
  gpsp_per_sht_desc,
  gpsp_sec_sect_code,
  gpsp_sect_sht_desc,
  gpsp_sec_scl_code,
  gpsp_ipp_code,
  gpsp_ipu_code,
  gpsp_limit_amt,
  gpsp_excess_amt,
  gsps_min_excess_amt,
  gsps_excess_calc_type,
  gsps_excess_percentage,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gpsp_per_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_sus_pol_sec_perils') }}
ORDER BY gpsp_per_code, valid_from
