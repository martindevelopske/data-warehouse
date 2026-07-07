-- source: stg_gin_fms_trngl_deleted  pk: tgl_no
SELECT
  tgl_no,
  tgl_vgl_btc_prd_period,
  tgl_vgl_btc_prd_brh_code,
  tgl_vgl_btc_prd_yer_year,
  tgl_vgl_btc_no,
  tgl_vgl_no,
  tgl_narrative,
  tgl_bcamt,
  tgl_fcamt,
  tgl_side,
  tgl_crt_acc_number,
  tgl_crt_acc_org_code,
  tgl_crt_brh_code,
  tgl_ccb_code,
  tgl_chq_no,
  tgl_itfc_ref3,
  tgl_esc_code,
  tgl_auto_apportion,
  tgl_div_code,
  tgl_sbu_code,
  tgl_location_code,
  tgl_prod_code,
  tgl_prod_source,
  tgl_payee,
  tgl_gis_reposted,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tgl_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_fms_trngl_deleted') }}
ORDER BY tgl_no, valid_from
