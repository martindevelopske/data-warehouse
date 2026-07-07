-- source: stg_gin_busin_burglary_sch  pk: bbs_code
SELECT
  bbs_code,
  bbs_ipu_code,
  bbs_item,
  bbs_declared_si,
  bbs_first_loss_si,
  bbs_item_no,
  bbs_qr_code,
  bbs_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bbs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_busin_burglary_sch') }}
ORDER BY bbs_code, valid_from
