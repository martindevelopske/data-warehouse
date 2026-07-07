-- source: stg_tqc_direct_debit_sub_batch  pk: dsb_code
SELECT
  dsb_code,
  dsb_dd_code,
  dsb_created_by,
  dsb_created_date,
  dsb_status,
  dsb_total_records,
  dsb_receipt_no,
  dsb_receipt_date,
  dsb_receipted,
  dsb_alloc_status,
  dd_gross_net_charge,
  dsb_total_records_receipted,
  dsb_records_allocated,
  dsb_records_alloc_success,
  dsb_records_alloc_fail,
  dsb_alloc_percent,
  dsb_alloc_success_perc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY dsb_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_direct_debit_sub_batch') }}
ORDER BY dsb_code, valid_from
