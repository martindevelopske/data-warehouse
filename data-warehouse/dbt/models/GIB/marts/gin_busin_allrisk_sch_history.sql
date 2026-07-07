-- source: stg_gin_busin_allrisk_sch  pk: bas_code
SELECT
  bas_code,
  bas_ipu_code,
  bas_item,
  bas_si,
  bas_item_no,
  bas_qr_code,
  bas_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bas_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_busin_allrisk_sch') }}
ORDER BY bas_code, valid_from
