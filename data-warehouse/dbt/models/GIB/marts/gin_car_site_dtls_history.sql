-- source: stg_gin_car_site_dtls  pk: gcsd_code
SELECT
  gcsd_code,
  gcsd_title,
  gcsd_site,
  gcsd_principle,
  gcsd_nature_wrk,
  gcsd_main_contr,
  gcsd_ipu_code,
  gcsd_sub_contract,
  gcsd_excess_minimum,
  gcsd_excess_amt,
  gcsd_test_prd,
  gcsd_main_prd,
  gcsd_comm_prd,
  gcsd_qsr_code,
  gcsd_qr_code,
  gcsd_tpl,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gcsd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_car_site_dtls') }}
ORDER BY gcsd_code, valid_from
