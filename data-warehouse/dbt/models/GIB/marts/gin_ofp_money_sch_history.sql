-- source: stg_gin_ofp_money_sch  pk: oms_code
SELECT
  oms_code,
  oms_ipu_code,
  oms_limit_desc,
  oms_limit_amt,
  oms_itemno,
  oms_qr_code,
  oms_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY oms_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ofp_money_sch') }}
ORDER BY oms_code, valid_from
