-- source: stg_gin_deterio_stock_sch  pk: dss_code
SELECT
  dss_code,
  dss_ipu_code,
  dss_item_no,
  dss_item_type,
  dss_max_qty,
  dss_chamber_nos,
  dss_no_claim_prd,
  dss_si_amt,
  dss_qr_code,
  dss_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY dss_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_deterio_stock_sch') }}
ORDER BY dss_code, valid_from
