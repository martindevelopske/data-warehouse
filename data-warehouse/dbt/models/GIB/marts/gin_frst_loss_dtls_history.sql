-- source: stg_gin_frst_loss_dtls  pk: fst_code
SELECT
  fst_code,
  fst_amnt,
  fst_ipu_code,
  fst_qr_code,
  fst_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY fst_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_frst_loss_dtls') }}
ORDER BY fst_code, valid_from
