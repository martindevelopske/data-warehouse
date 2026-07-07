-- source: stg_gin_busin_public_sch  pk: bps_code
SELECT
  bps_code,
  bps_ipu_code,
  bps_item,
  bps_si,
  bps_item_no,
  bps_qr_code,
  bps_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bps_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_busin_public_sch') }}
ORDER BY bps_code, valid_from
