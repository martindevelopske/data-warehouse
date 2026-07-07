-- source: stg_gin_recovery_details  pk: crcvdt_code
SELECT
  crcvdt_code,
  crcvdt_amount,
  crcvdt_date,
  crcvdt_cmb_claim_no,
  crcvdt_rec_type,
  crcvdt_recovery_desc,
  crcvdt_payee,
  crcvdt_paid,
  crcvdt_pay_knock,
  crcvdt_done_by,
  crcvdt_ggt_trans_no,
  crcvdt_cpv_voucher_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY crcvdt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_recovery_details') }}
ORDER BY crcvdt_code, valid_from
