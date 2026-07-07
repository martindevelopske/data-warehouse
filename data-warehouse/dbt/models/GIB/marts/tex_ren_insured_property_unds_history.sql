-- source: stg_tex_ren_insured_property_unds  pk: ipu_code
SELECT
  ipu_code,
  ipu_prorata,
  ipu_cover_days,
  ipu_covt_code,
  ipu_covt_sht_desc,
  ipu_wef,
  ipu_wet,
  ipu_pol_policy_no,
  ipu_tot_endos_prem_dif,
  ipu_property_id,
  ipu_sec_scl_code,
  ipu_tot_value,
  ipu_pol_batch_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ipu_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tex_ren_insured_property_unds') }}
ORDER BY ipu_code, valid_from
