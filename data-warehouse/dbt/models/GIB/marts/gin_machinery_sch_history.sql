-- source: stg_gin_machinery_sch  pk: mas_code
SELECT
  mas_code,
  mas_ipu_code,
  mas_item_no,
  mas_item_qty,
  mas_item_desc,
  mas_deductible_amt,
  mas_amt,
  mas_deductible_yn,
  mas_manufacture_year,
  mas_qr_code,
  mas_qsr_code,
  mas_revltions,
  mas_tpl,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mas_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_machinery_sch') }}
ORDER BY mas_code, valid_from
