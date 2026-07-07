-- source: stg_gin_busin_electronic_sch  pk: bes_code
SELECT
  bes_code,
  bes_ipu_code,
  bes_item,
  bes_si,
  bes_qr_code,
  bes_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bes_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_busin_electronic_sch') }}
ORDER BY bes_code, valid_from
