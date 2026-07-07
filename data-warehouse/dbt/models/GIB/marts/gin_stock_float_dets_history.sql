-- source: stg_gin_stock_float_dets  pk: sfd_code
SELECT
  sfd_code,
  sfd_ipu_code,
  sfd_limit_desc,
  sfd_limit_amt,
  sfd_itemno,
  sfd_qr_code,
  sfd_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sfd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_stock_float_dets') }}
ORDER BY sfd_code, valid_from
