-- source: stg_gin_grp_details_sch  pk: grpd_code
SELECT
  grpd_code,
  grpd_grp_code,
  grpd_benefit,
  grpd_free_cover,
  grpd_medical_req,
  grpd_exp_rider,
  grpd_terr_limit,
  grpd_ipu_code,
  grpd_qr_code,
  grpd_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY grpd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_grp_details_sch') }}
ORDER BY grpd_code, valid_from
