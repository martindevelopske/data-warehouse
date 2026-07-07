-- source: stg_gin_ren_policy_subcl_clauses  pk: poscl_code
SELECT
  poscl_code,
  poscl_cls_code,
  poscl_sht_desc,
  poscl_heading,
  poscl_scl_code,
  poscl_pol_policy_no,
  poscl_cls_type,
  poscl_clause,
  poscl_cls_editable,
  poscl_new,
  poscl_pol_batch_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY poscl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ren_policy_subcl_clauses') }}
ORDER BY poscl_code, valid_from
