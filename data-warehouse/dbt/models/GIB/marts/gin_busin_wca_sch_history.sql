-- source: stg_gin_busin_wca_sch  pk: bwsc_code
SELECT
  bwsc_code,
  bwsc_ipu_code,
  bwsc_emp_desc,
  bwsc_estm_no_emp,
  bwsc_annl_wages,
  bwsc_itemno,
  bwsc_qr_code,
  bwsc_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bwsc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_busin_wca_sch') }}
ORDER BY bwsc_code, valid_from
