-- source: stg_tqc_direct_debit  pk: dd_code
SELECT
  dd_code,
  dd_ref_no,
  dd_sent_yn,
  dd_acnt_no,
  dd_book_date,
  dd_bbr_code,
  dd_status,
  dd_receipted,
  dd_value_date,
  dd_raised_by,
  dd_date,
  dd_bnk_code,
  dd_auth_by,
  dd_auth_date,
  dd_authorized,
  dd_file_generated,
  dd_file_no,
  dd_gen_date_value,
  dd_receipt_date,
  dd_receipt_no,
  dd_alloc_status,
  dd_total_records,
  dd_records_allocated,
  dd_records_alloc_success,
  dd_records_alloc_fail,
  dd_alloc_percent,
  dd_alloc_success_perc,
  dd_est_alloc_compl_date,
  dd_prod_code,
  dd_gross_net_charge,
  dd_ren_book_date_to,
  dd_ren_book_date_from,
  dd_book_date_to,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY dd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_direct_debit') }}
ORDER BY dd_code, valid_from
