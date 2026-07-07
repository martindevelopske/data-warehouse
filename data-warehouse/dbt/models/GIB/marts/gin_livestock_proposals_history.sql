-- source: stg_gin_livestock_proposals  pk: liv_code
SELECT
  liv_code,
  liv_shed_particulars,
  liv_sole_occupation,
  liv_fenced_river,
  liv_dip_facility,
  liv_dip_freq,
  liv_prvt_dip,
  liv_water_holes,
  liv_prvt_vet,
  liv_vets_avlbl,
  liv_dist_frm_vet,
  liv_vet_freq,
  liv_animal_health,
  liv_injuries,
  liv_cont_disease,
  liv_branding_mode,
  liv_oth_branded_uninsured,
  liv_anim_owner,
  liv_anim_interest,
  liv_ipp_code,
  liv_ipu_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY liv_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_livestock_proposals') }}
ORDER BY liv_code, valid_from
