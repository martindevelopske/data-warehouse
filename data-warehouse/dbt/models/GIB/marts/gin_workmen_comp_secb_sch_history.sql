-- source: stg_gin_workmen_comp_secb_sch  pk: wcsb_code
SELECT
  wcsb_code,
  wcsb_ipu_code,
  wcsb_occupation,
  wcsb_covered,
  wcsb_est_no_emp,
  wcsb_est_total_sal,
  wcsb_itemno,
  wcsb_qr_code,
  wcsb_qsr_code,
  wcsb_death,
  wcsb_ptd,
  wcsb_ttd,
  wcsb_med_exp,
  wcsb_funeral_exp,
  wcsb_occptnl_diseases,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY wcsb_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_workmen_comp_secb_sch') }}
ORDER BY wcsb_code, valid_from
