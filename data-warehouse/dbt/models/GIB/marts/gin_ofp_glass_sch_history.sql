-- source: stg_gin_ofp_glass_sch  pk: ogs_code
SELECT
  ogs_code,
  ogs_ipu_code,
  ogs_limit_amt,
  ogs_limit_desc,
  ogs_itemno,
  ogs_qr_code,
  ogs_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ogs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ofp_glass_sch') }}
ORDER BY ogs_code, valid_from
