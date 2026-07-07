-- source: stg_tqc_direct_debit_sub_batch_dtls  pk: ddsb_code
SELECT
  ddsb_code,
  ddsb_ddh_code,
  ddsb_ddd_code,
  ddsb_dsb_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ddsb_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_direct_debit_sub_batch_dtls') }}
ORDER BY ddsb_code, valid_from
