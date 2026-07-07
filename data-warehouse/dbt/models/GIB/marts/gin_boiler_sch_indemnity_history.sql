-- source: stg_gin_boiler_sch_indemnity  pk: bsi_code
SELECT
  bsi_code,
  bsi_ipu_code,
  bsi_indemnity_limit,
  bsi_qr_code,
  bsi_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bsi_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_boiler_sch_indemnity') }}
ORDER BY bsi_code, valid_from
