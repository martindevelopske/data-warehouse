-- source: stg_gin_quotation_slip_prod_sects  pk: qsps_code
SELECT
  qsps_code,
  qsps_qsp_code,
  qsps_sect_code,
  qsps_covt_code,
  qsps_limit_amt,
  qsps_prem_rate,
  qsps_prem_amt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY qsps_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_quotation_slip_prod_sects') }}
ORDER BY qsps_code, valid_from
