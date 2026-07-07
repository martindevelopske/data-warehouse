-- source: stg_temp_etims_data  pk: gtk_date
SELECT
  gtk_date,
  pr_drcr_no,
  gkt_ref_no,
  gkt_sale_url,
  gtk_time,
  etims_invoice_number,
  net_amount,
  invoice_number,
  internal_data,
  receipt_singnature,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gtk_date ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_temp_etims_data') }}
ORDER BY gtk_date, valid_from
