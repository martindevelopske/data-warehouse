-- source: stg_gin_kr_transferred_data_failed  pk: gkt_code
SELECT
  gkt_code,
  gkt_pr_code,
  gkt_ref_no,
  gkt_sale_url,
  gtk_date,
  gkt_pol_batch_no,
  gkt_digitax_id,
  gkt_qr_code,
  gkt_transferred,
  gkt_kra_ref_code,
  gtk_time,
  gkt_kra_receipt_ref,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gkt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_kr_transferred_data_failed') }}
ORDER BY gkt_code, valid_from
