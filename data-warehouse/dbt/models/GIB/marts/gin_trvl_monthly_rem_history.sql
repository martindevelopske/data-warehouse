-- source: stg_gin_trvl_monthly_rem  pk: rem_trans_no
SELECT
  rem_trans_no,
  rem_date_from,
  rem_date_to,
  rem_month,
  rem_year,
  rem_processed_by,
  rem_chq_no,
  rem_chq_date,
  rem_rq_date,
  rem_rq_by,
  rem_amount_paid,
  rem_vat,
  rem_cur_code,
  rem_processed,
  rem_cur_rate,
  rem_agn_code,
  rem_agn_sht_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rem_trans_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_trvl_monthly_rem') }}
ORDER BY rem_trans_no, valid_from
