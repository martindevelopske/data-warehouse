-- source: stg_gin_busin_money_a_sch  pk: bmsa_code
SELECT
  bmsa_code,
  bmsa_ipu_code,
  bmsa_item,
  bmsa_si,
  bmsa_item_no,
  bmsa_qr_code,
  bmsa_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bmsa_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_busin_money_a_sch') }}
ORDER BY bmsa_code, valid_from
