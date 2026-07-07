-- source: stg_gin_workmen_comp_sch  pk: wcs_code
SELECT
  wcs_code,
  wcs_ipu_code,
  wcs_occupation,
  wcs_covered,
  wcs_est_no_emp,
  wcs_est_total_sal,
  wcs_itemno,
  wcs_qr_code,
  wcs_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY wcs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_workmen_comp_sch') }}
ORDER BY wcs_code, valid_from
