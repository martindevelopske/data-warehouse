-- source: stg_gis_cheques_status  pk: gcs_chq_code
SELECT
  gcs_chq_code,
  gcs_chq_voucher_no,
  gcs_chq_voucher_date,
  gcs_chq_item,
  gcs_chq_amount,
  gcs_chq_payee,
  gcs_chq_status,
  gcs_chq_no,
  gcs_chq_dt,
  gcs_chq_posted_by,
  gcs_chq_posted_dt,
  gcs_chq_status_desc,
  gcs_chq_status_dt,
  gcs_chq_contra,
  gcs_chq_contra_dt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gcs_chq_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gis_cheques_status') }}
ORDER BY gcs_chq_code, valid_from
