-- source: stg_fms_bank_slip_rpts  pk: bsr_no
SELECT
  bsr_no,
  bsr_desc,
  bsr_rpt_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bsr_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_fms_bank_slip_rpts') }}
ORDER BY bsr_no, valid_from
