-- source: stg_gin_upload_mpesa_stat  pk: ums_trans_code
SELECT
  ums_trans_code,
  ums_trx_date,
  ums_trans_amt,
  ums_trans_details,
  ums_sender_details,
  ums_new_acc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ums_trans_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_upload_mpesa_stat') }}
ORDER BY ums_trans_code, valid_from
