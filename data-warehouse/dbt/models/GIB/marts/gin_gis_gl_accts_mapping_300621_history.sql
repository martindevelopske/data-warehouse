-- source: stg_gin_gis_gl_accts_mapping_300621  pk: gggam_code
SELECT
  gggam_code,
  gggam_gggap_code,
  gggam_trnt_code,
  gggam_trnt_type,
  gggam_acc_no,
  gggam_contra_acc_no,
  gggam_frgn_acc_no,
  gggam_frgn_contra_acc_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gggam_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_gis_gl_accts_mapping_300621') }}
ORDER BY gggam_code, valid_from
