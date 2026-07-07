-- source: stg_gin_public_liab_sch_f  pk: plf_code
SELECT
  plf_code,
  plf_item_no,
  plf_item_desc,
  plf_limit,
  plf_premises,
  plf_public,
  plf_ipu_code,
  plf_qr_code,
  plf_qsr_code,
  plf_project_title,
  plf_principal,
  plf_ann_premium_cover,
  plf_no_of_directors,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY plf_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_public_liab_sch_f') }}
ORDER BY plf_code, valid_from
