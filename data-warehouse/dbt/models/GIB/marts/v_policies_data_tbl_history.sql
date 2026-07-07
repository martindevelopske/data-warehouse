-- source: stg_v_policies_data_tbl  pk: rskrg_pol_ren_endos_no
SELECT
  rskrg_pol_ren_endos_no,
  rskrg_scl_code,
  effwet,
  ipu_eff_wef,
  ipu_eff_wet,
  ipuproperty,
  ipu_covt_sht_desc,
  vehiclemake,
  vehiclemodel,
  insured,
  policyno,
  certno,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rskrg_pol_ren_endos_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_v_policies_data_tbl') }}
ORDER BY rskrg_pol_ren_endos_no, valid_from
