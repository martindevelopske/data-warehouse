-- source: stg_gin_busin_indemnity_sch  pk: bis_code
SELECT
  bis_code,
  bis_ipu_code,
  bis_indemnity,
  bis_qr_code,
  bis_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bis_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_busin_indemnity_sch') }}
ORDER BY bis_code, valid_from
