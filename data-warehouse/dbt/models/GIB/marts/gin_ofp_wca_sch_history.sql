-- source: stg_gin_ofp_wca_sch  pk: ows_code
SELECT
  ows_code,
  ows_ipu_code,
  ows_si_amt,
  ows_qr_code,
  ows_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ows_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ofp_wca_sch') }}
ORDER BY ows_code, valid_from
