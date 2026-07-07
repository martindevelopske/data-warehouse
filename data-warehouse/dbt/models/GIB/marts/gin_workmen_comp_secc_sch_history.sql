-- source: stg_gin_workmen_comp_secc_sch  pk: wcsc_code
SELECT
  wcsc_code,
  wcsc_ipu_code,
  wcsc_covered,
  wcsc_qr_code,
  wcsc_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY wcsc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_workmen_comp_secc_sch') }}
ORDER BY wcsc_code, valid_from
