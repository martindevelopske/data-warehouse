-- source: stg_gin_sports_sch  pk: sp_code
SELECT
  sp_code,
  sp_ipu_code,
  sp_item,
  sp_item_desc,
  sp_amt,
  sp_itemno,
  sp_qr_code,
  sp_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_sports_sch') }}
ORDER BY sp_code, valid_from
