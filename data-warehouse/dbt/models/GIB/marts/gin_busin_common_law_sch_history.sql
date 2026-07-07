-- source: stg_gin_busin_common_law_sch  pk: bcl_code
SELECT
  bcl_code,
  bcl_ipu_code,
  bcl_emp_desc,
  bcl_estm_no_emp,
  bcl_annl_wages,
  bcl_itemno,
  bcl_qr_code,
  bcl_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bcl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_busin_common_law_sch') }}
ORDER BY bcl_code, valid_from
