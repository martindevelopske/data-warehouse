-- source: stg_ik_clm_doc_checklist  pk: clmdoc_code
SELECT
  clmdoc_code,
  clmdoc_type,
  clmdoc_spec_area,
  clmdoc_required_doc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY clmdoc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_ik_clm_doc_checklist') }}
ORDER BY clmdoc_code, valid_from
