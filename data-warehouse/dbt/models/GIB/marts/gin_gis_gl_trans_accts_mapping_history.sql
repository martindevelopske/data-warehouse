-- source: stg_gin_gis_gl_trans_accts_mapping  pk: gggtm_code
SELECT
  gggtm_code,
  gggtm_gggam_code,
  gggtm_gggap_code,
  gggtm_trnt_code,
  gggtm_trnt_type,
  gggtm_btr_trans_code,
  gggtm_acc_no,
  gggtm_contra_acc_no,
  gggtm_frgn_acc_no,
  gggtm_frgn_contra_acc_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gggtm_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_gis_gl_trans_accts_mapping') }}
ORDER BY gggtm_code, valid_from
