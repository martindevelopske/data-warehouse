-- source: stg_gin_golfers_props  pk: gol_code
SELECT
  gol_code,
  gol_phy_inf_defect,
  gol_good_health,
  gol_accidents_loss,
  gol_caddy_inj,
  gol_ipp_code,
  gol_ipu_code,
  gol_pers_acc,
  gol_equip_loss,
  gol_loss_pers_effects,
  gol_third_party_claim,
  gol_any_decline,
  gol_dtls_insurance,
  gol_qr_code,
  gol_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gol_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_golfers_props') }}
ORDER BY gol_code, valid_from
