-- source: stg_gin_hotel_loss_sch  pk: hls_code
SELECT
  hls_code,
  hls_ipu_code,
  hls_item,
  hls_si,
  hls_item_no,
  hls_qr_code,
  hls_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY hls_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_hotel_loss_sch') }}
ORDER BY hls_code, valid_from
